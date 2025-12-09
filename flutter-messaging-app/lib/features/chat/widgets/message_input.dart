import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../models/message_model.dart';
import '../../../core/constants/app_constants.dart';

class MessageInput extends ConsumerStatefulWidget {
  final String chatId;
  final bool isGroup;
  final FocusNode? focusNode;
  final Function({
    required String content,
    MessageType messageType,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    String? replyToId,
  })? onSendMessage;
  final Function(bool)? onTyping;

  const MessageInput({
    super.key,
    required this.chatId,
    required this.isGroup,
    this.focusNode,
    this.onSendMessage,
    this.onTyping,
  });

  @override
  ConsumerState<MessageInput> createState() => _MessageInputState();
}

class _MessageInputState extends ConsumerState<MessageInput> {
  final TextEditingController _textController = TextEditingController();
  bool _isRecording = false;
  bool _isUploading = false;
  String? _replyingToMessageId;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          ),
        ),
      ),
      child: Column(
        children: [
          // Reply preview
          if (_replyingToMessageId != null) _buildReplyPreview(),

          Row(
            children: [
              // Attachment button
              IconButton(
                onPressed: _showAttachmentOptions,
                icon: Icon(
                  Icons.attach_file,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              // Text input
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Theme.of(context)
                          .colorScheme
                          .outline
                          .withOpacity(0.3),
                    ),
                  ),
                  child: TextField(
                    controller: _textController,
                    focusNode: widget.focusNode,
                    maxLines: 5,
                    minLines: 1,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onChanged: _onTextChanged,
                    onSubmitted: _onTextSubmitted,
                  ),
                ),
              ),

              // Camera button
              IconButton(
                onPressed: _takePhoto,
                icon: Icon(
                  Icons.camera_alt,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),

              // Voice record / Send button
              _isRecording
                  ? IconButton(
                      onPressed: _stopRecording,
                      icon: Icon(
                        Icons.stop,
                        color: Theme.of(context).colorScheme.error,
                      ),
                    )
                  : _textController.text.trim().isEmpty
                      ? IconButton(
                          onPressed: _startRecording,
                          icon: Icon(
                            Icons.mic,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        )
                      : IconButton(
                          onPressed: _sendTextMessage,
                          icon: Icon(
                            Icons.send,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReplyPreview() {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 3,
          ),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.reply,
            size: 16,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Replying to message...', // TODO: Get actual reply content
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            onPressed: _cancelReply,
            icon: Icon(
              Icons.close,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }

  void _onTextChanged(String text) {
    widget.onTyping?.call(text.trim().isNotEmpty);
  }

  void _onTextSubmitted(String text) {
    if (text.trim().isNotEmpty) {
      _sendTextMessage();
    }
  }

  void _sendTextMessage() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    widget.onSendMessage?.call(
      content: text,
      messageType: MessageType.text,
      replyToId: _replyingToMessageId,
    );

    _textController.clear();
    _cancelReply();
    widget.onTyping?.call(false);
  }

  void _showAttachmentOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: AppConstants.defaultPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Photo/Video
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Photo & Video'),
              onTap: () {
                Navigator.pop(context);
                _pickImage();
              },
            ),

            // Document
            ListTile(
              leading: const Icon(Icons.insert_drive_file),
              title: const Text('Document'),
              onTap: () {
                Navigator.pop(context);
                _pickDocument();
              },
            ),

            // Location
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Location'),
              onTap: () {
                Navigator.pop(context);
                _shareLocation();
              },
            ),

            // Contact
            ListTile(
              leading: const Icon(Icons.contact_page),
              title: const Text('Contact'),
              onTap: () {
                Navigator.pop(context);
                _shareContact();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        _uploadAndSendMedia(
          filePath: pickedFile.path,
          mediaType: 'image',
          messageType: MessageType.image,
        );
      }
    } catch (e) {
      _showError('Failed to pick image: $e');
    }
  }

  Future<void> _takePhoto() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        _uploadAndSendMedia(
          filePath: pickedFile.path,
          mediaType: 'image',
          messageType: MessageType.image,
        );
      }
    } catch (e) {
      _showError('Failed to take photo: $e');
    }
  }

  Future<void> _pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'doc',
          'docx',
          'txt',
          'rtf',
          'mp4',
          'mov',
          'avi',
          'mkv',
          'mp3',
          'wav',
          'm4a',
          'ogg',
        ],
      );

      if (result != null && result.files.single.path != null) {
        final file = result.files.single;
        String mediaType;
        MessageType messageType;

        if (file.extension!.toLowerCase().startsWith('image')) {
          mediaType = 'image';
          messageType = MessageType.image;
        } else if (file.extension!.toLowerCase().startsWith('video')) {
          mediaType = 'video';
          messageType = MessageType.video;
        } else if (file.extension!.toLowerCase().startsWith('audio')) {
          mediaType = 'audio';
          messageType = MessageType.audio;
        } else {
          mediaType = 'file';
          messageType = MessageType.file;
        }

        _uploadAndSendMedia(
          filePath: file.path!,
          mediaType: mediaType,
          messageType: messageType,
          fileSize: file.size,
        );
      }
    } catch (e) {
      _showError('Failed to pick document: $e');
    }
  }

  Future<void> _uploadAndSendMedia({
    required String filePath,
    required String mediaType,
    required MessageType messageType,
    int? fileSize,
  }) async {
    setState(() => _isUploading = true);

    try {
      // TODO: Upload file to server
      // For now, we'll simulate upload
      await Future.delayed(const Duration(seconds: 2));

      final mediaUrl =
          'https://example.com/uploads/${DateTime.now().millisecondsSinceEpoch}.$mediaType';

      widget.onSendMessage?.call(
        content: '', // Text content can be empty for media messages
        messageType: messageType,
        mediaUrl: mediaUrl,
        mediaType: mediaType,
        mediaSize: fileSize,
        replyToId: _replyingToMessageId,
      );

      _cancelReply();
    } catch (e) {
      _showError('Failed to upload file: $e');
    } finally {
      setState(() => _isUploading = false);
    }
  }

  void _shareLocation() {
    // TODO: Get current location and share
    widget.onSendMessage?.call(
      content: 'Location shared',
      messageType: MessageType.location,
      replyToId: _replyingToMessageId,
    );
    _cancelReply();
  }

  void _shareContact() {
    // TODO: Share contact
    widget.onSendMessage?.call(
      content: 'Contact shared',
      messageType: MessageType.contact,
      replyToId: _replyingToMessageId,
    );
    _cancelReply();
  }

  void _startRecording() {
    setState(() => _isRecording = true);
    // TODO: Start voice recording
  }

  void _stopRecording() {
    setState(() => _isRecording = false);
    // TODO: Stop recording and send audio message
  }

  void _cancelReply() {
    setState(() => _replyingToMessageId = null);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
