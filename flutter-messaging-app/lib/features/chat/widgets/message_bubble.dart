import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/hive_models.dart';
import '../models/message_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class MessageBubble extends ConsumerWidget {
  final HiveMessage message;
  final HiveMessage? previousMessage;
  final bool isFromCurrentUser;
  final VoidCallback? onReply;
  final Function(String)? onReaction;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const MessageBubble({
    super.key,
    required this.message,
    this.previousMessage,
    required this.isFromCurrentUser,
    this.onReply,
    this.onReaction,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Check if we should show the avatar and timestamp
    final showAvatar = _shouldShowAvatar();
    final showTimestamp = _shouldShowTimestamp();

    return Container(
      margin: EdgeInsets.only(
        top: showTimestamp ? 16 : 4,
        bottom: 4,
        left: isFromCurrentUser ? 64 : 8,
        right: isFromCurrentUser ? 8 : 64,
      ),
      child: Column(
        crossAxisAlignment: isFromCurrentUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          // Timestamp and avatar for non-current user
          if (!isFromCurrentUser && showAvatar) ...[
            Row(
              children: [
                _buildAvatar(context),
                const SizedBox(width: 8),
                _buildTimestamp(context),
              ],
            ),
            const SizedBox(height: 4),
          ],

          // Message bubble
          _buildMessageBubble(context, isDark),

          // Timestamp for current user
          if (isFromCurrentUser && showTimestamp) ...[
            const SizedBox(height: 4),
            _buildTimestamp(context),
          ],

          // Message status for current user
          if (isFromCurrentUser) ...[
            const SizedBox(height: 2),
            _buildMessageStatus(context),
          ],
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1, end: 0);
  }

  Widget _buildAvatar(BuildContext context) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      backgroundImage: message.senderAvatar != null
          ? CachedNetworkImageProvider(message.senderAvatar!)
          : null,
      child: message.senderAvatar == null
          ? Icon(
              Icons.person,
              size: 16,
              color: Theme.of(context).colorScheme.primary,
            )
          : null,
    );
  }

  Widget _buildMessageBubble(BuildContext context, bool isDark) {
    final bubbleColor = isFromCurrentUser
        ? AppTheme.getSentMessageColor(isDark)
        : AppTheme.getReceivedMessageColor(isDark);

    final textColor = isFromCurrentUser
        ? Colors.white
        : Theme.of(context).colorScheme.onBackground;

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: bubbleColor,
        borderRadius: BorderRadius.circular(20).copyWith(
          bottomLeft: isFromCurrentUser
              ? Radius.circular(20)
              : const Radius.circular(4),
          bottomRight: isFromCurrentUser
              ? const Radius.circular(4)
              : Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Reply preview
          if (message.replyToId != null) _buildReplyPreview(context),

          // Message content
          _buildMessageContent(context, textColor),

          // Media preview
          if (message.mediaUrl != null) _buildMediaPreview(context),

          // Edit indicator
          if (message.isEdited)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'edited',
                style: TextStyle(
                  fontSize: 10,
                  color: textColor.withOpacity(0.7),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildReplyPreview(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 2,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Replying to message...', // TODO: Get actual reply content
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.8),
                fontStyle: FontStyle.italic,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageContent(BuildContext context, Color textColor) {
    final messageType = MessageType.values[message.messageType];

    switch (messageType) {
      case MessageType.text:
        return Text(
          message.content,
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            height: 1.4,
          ),
        );

      case MessageType.location:
        return _buildLocationMessage(context, textColor);

      case MessageType.contact:
        return _buildContactMessage(context, textColor);

      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildMediaPreview(BuildContext context) {
    final messageType = MessageType.values[message.messageType];

    switch (messageType) {
      case MessageType.image:
        return _buildImagePreview(context);
      case MessageType.video:
        return _buildVideoPreview(context);
      case MessageType.audio:
        return _buildAudioPreview(context);
      case MessageType.file:
        return _buildFilePreview(context);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildImagePreview(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CachedNetworkImage(
          imageUrl: message.mediaUrl!,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            height: 200,
            color: Colors.grey[300],
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            height: 200,
            color: Colors.grey[300],
            child: const Icon(Icons.error),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoPreview(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      height: 200,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          CachedNetworkImage(
            imageUrl: message.mediaUrl!, // Thumbnail URL
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const Center(
            child: Icon(
              Icons.play_circle_filled,
              size: 64,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioPreview(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.play_arrow,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Audio Message',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  _formatDuration(
                      message.mediaSize ?? 0), // Using mediaSize for duration
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilePreview(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.insert_drive_file,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'File',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  _formatFileSize(message.mediaSize ?? 0),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationMessage(BuildContext context, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on,
            color: textColor,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Location Shared',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactMessage(BuildContext context, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.contact_page,
            color: textColor,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Contact Shared',
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimestamp(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        _formatTime(message.createdAt),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color:
                  Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
              fontSize: 11,
            ),
      ),
    );
  }

  Widget _buildMessageStatus(BuildContext context) {
    IconData statusIcon;
    Color statusColor;

    switch (message.status) {
      case 0: // Sending
        statusIcon = Icons.schedule;
        statusColor = Colors.grey;
        break;
      case 1: // Sent
        statusIcon = Icons.check;
        statusColor = Colors.grey;
        break;
      case 2: // Delivered
        statusIcon = Icons.done_all;
        statusColor = Colors.grey;
        break;
      case 3: // Read
        statusIcon = Icons.done_all;
        statusColor = Theme.of(context).colorScheme.primary;
        break;
      case 4: // Failed
        statusIcon = Icons.error;
        statusColor = Colors.red;
        break;
      default:
        statusIcon = Icons.schedule;
        statusColor = Colors.grey;
    }

    return Icon(
      statusIcon,
      size: 16,
      color: statusColor,
    );
  }

  bool _shouldShowAvatar() {
    if (isFromCurrentUser) return false;

    if (previousMessage == null) return true;

    // Show avatar if sender changed or time gap is more than 5 minutes
    final timeDiff = message.createdAt.difference(previousMessage!.createdAt);
    return previousMessage!.senderId != message.senderId ||
        timeDiff.inMinutes > 5;
  }

  bool _shouldShowTimestamp() {
    if (previousMessage == null) return true;

    // Show timestamp if time gap is more than 5 minutes
    final timeDiff = message.createdAt.difference(previousMessage!.createdAt);
    return timeDiff.inMinutes > 5;
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${dateTime.day}/${dateTime.month} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else if (difference.inHours > 0) {
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'now';
    }
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    } else {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
  }
}
