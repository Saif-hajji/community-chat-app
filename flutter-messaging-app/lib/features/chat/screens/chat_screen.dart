import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../providers/chat_provider.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input.dart';
import '../widgets/typing_indicator.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../models/message_model.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String chatId;
  final bool isGroup;
  final String? name;
  final String? avatarUrl;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.isGroup,
    this.name,
    this.avatarUrl,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  final FocusNode _messageFocusNode = FocusNode();
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(messageProvider(widget.chatId).notifier)
          .loadMessages(widget.chatId);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(messageProvider(widget.chatId));
    final typingUsers = ref.watch(typingUsersProvider);

    return Scaffold(
      appBar: AppBar(
        title: _buildAppBarTitle(),
        actions: [
          // Voice/video call buttons
          if (!widget.isGroup) ...[
            IconButton(
              onPressed: () => _makeCall(false),
              icon: const Icon(Icons.call),
            ),
            IconButton(
              onPressed: () => _makeCall(true),
              icon: const Icon(Icons.videocam),
            ),
          ],

          // More options
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'view_info',
                child: ListTile(
                  leading: Icon(Icons.info),
                  title: Text('View Info'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'search',
                child: ListTile(
                  leading: Icon(Icons.search),
                  title: Text('Search Messages'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              if (widget.isGroup)
                const PopupMenuItem(
                  value: 'participants',
                  child: ListTile(
                    leading: Icon(Icons.group),
                    title: Text('Participants'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              const PopupMenuItem(
                value: 'mute',
                child: ListTile(
                  leading: Icon(Icons.notifications_off),
                  title: Text('Mute Notifications'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'clear_chat',
                child: ListTile(
                  leading: Icon(Icons.clear_all),
                  title: Text('Clear Chat'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: messagesAsync.when(
              data: (messages) {
                return Column(
                  children: [
                    // Loading more indicator
                    if (_isLoadingMore)
                      Container(
                        padding: const EdgeInsets.all(16),
                        child: const CircularProgressIndicator(),
                      ),

                    // Messages
                    Expanded(
                      child: ListView.builder(
                        controller: _scrollController,
                        reverse: true,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemCount:
                            messages.length + (typingUsers.isNotEmpty ? 1 : 0),
                        itemBuilder: (context, index) {
                          // Typing indicator
                          if (index == 0 && typingUsers.isNotEmpty) {
                            return TypingIndicator(
                              typingUsers: typingUsers.toList(),
                            );
                          }

                          final messageIndex =
                              typingUsers.isNotEmpty ? index - 1 : index;
                          if (messageIndex < 0 ||
                              messageIndex >= messages.length) {
                            return const SizedBox.shrink();
                          }

                          final message = messages[messageIndex];
                          final previousMessage =
                              messageIndex < messages.length - 1
                                  ? messages[messageIndex + 1]
                                  : null;

                          return MessageBubble(
                            message: message,
                            previousMessage: previousMessage,
                            isFromCurrentUser: _isFromCurrentUser(message),
                            onReply: () => _replyToMessage(message),
                            onReaction: (emoji) => _addReaction(message, emoji),
                            onDelete: () => _deleteMessage(message),
                            onEdit: () => _editMessage(message),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Failed to load messages',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      error.toString(),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        ref
                            .read(messageProvider(widget.chatId).notifier)
                            .loadMessages(widget.chatId, refresh: true);
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Message input
          MessageInput(
            chatId: widget.chatId,
            isGroup: widget.isGroup,
            focusNode: _messageFocusNode,
            onSendMessage: _sendMessage,
            onTyping: _onTyping,
          ),
        ],
      ),
    );
  }

  Widget _buildAppBarTitle() {
    return Row(
      children: [
        // Avatar
        CircleAvatar(
          radius: 20,
          backgroundColor:
              Theme.of(context).colorScheme.primary.withOpacity(0.1),
          backgroundImage:
              widget.avatarUrl != null ? NetworkImage(widget.avatarUrl!) : null,
          child: widget.avatarUrl == null
              ? Icon(
                  widget.isGroup ? Icons.group : Icons.person,
                  size: 20,
                  color: Theme.of(context).colorScheme.primary,
                )
              : null,
        ),

        const SizedBox(width: 12),

        // Name and status
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.name ?? 'Unknown',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (!widget.isGroup)
                Text(
                  'Online', // TODO: Get actual online status
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.online,
                      ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  bool _isFromCurrentUser(message) {
    // TODO: Get current user ID from auth provider
    return message.senderId == 'current_user_id';
  }

  void _sendMessage({
    required String content,
    MessageType messageType = MessageType.text,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    String? replyToId,
  }) {
    ref.read(chatProvider.notifier).sendMessage(
          chatId: widget.chatId,
          content: content,
          messageType: messageType,
          mediaUrl: mediaUrl,
          mediaType: mediaType,
          mediaSize: mediaSize,
          replyToId: replyToId,
        );

    // Scroll to bottom
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _onTyping(bool isTyping) {
    // TODO: Send typing indicator via WebSocket
  }

  void _replyToMessage(message) {
    // TODO: Implement message reply
  }

  void _addReaction(message, String emoji) {
    // TODO: Implement message reaction
  }

  void _deleteMessage(message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Message'),
        content: const Text('Are you sure you want to delete this message?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref
                  .read(messageProvider(widget.chatId).notifier)
                  .deleteMessage(message.id);
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _editMessage(message) {
    // TODO: Implement message editing
  }

  void _makeCall(bool isVideo) {
    context.go('/call', extra: {
      'isVideo': isVideo,
      'recipientId': widget.chatId,
      'recipientName': widget.name,
    });
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'view_info':
        // TODO: Navigate to chat info screen
        break;
      case 'search':
        _showSearchDialog();
        break;
      case 'participants':
        // TODO: Navigate to participants screen
        break;
      case 'mute':
        // TODO: Mute chat
        break;
      case 'clear_chat':
        _showClearChatConfirmation();
        break;
    }
  }

  void _showSearchDialog() {
    showSearch(
      context: context,
      delegate: MessageSearchDelegate(
        onSearch: (query) {
          // TODO: Implement message search
        },
      ),
    );
  }

  void _showClearChatConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Chat'),
        content: const Text(
          'Are you sure you want to clear all messages in this chat? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Clear chat messages
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}

class MessageSearchDelegate extends SearchDelegate<String> {
  final Function(String) onSearch;

  MessageSearchDelegate({required this.onSearch});

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, '');
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return const Center(child: Text('Enter search terms'));
    }

    onSearch(query);
    return const Center(child: CircularProgressIndicator());
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const SizedBox.shrink();
  }
}
