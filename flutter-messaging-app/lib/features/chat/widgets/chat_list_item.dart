import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/message_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class ChatListItem extends ConsumerWidget {
  final Chat chat;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const ChatListItem({
    super.key,
    required this.chat,
    required this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: chat.isPinned
            ? theme.colorScheme.primaryContainer.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: _buildAvatar(context),
        title: _buildTitle(context),
        subtitle: _buildSubtitle(context),
        trailing: _buildTrailing(context),
        onTap: onTap,
        onLongPress: onLongPress,
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor:
              Theme.of(context).colorScheme.primary.withOpacity(0.1),
          backgroundImage: chat.avatarUrl != null
              ? CachedNetworkImageProvider(chat.avatarUrl!)
              : null,
          child: chat.avatarUrl == null
              ? Icon(
                  chat.isGroup ? Icons.group : Icons.person,
                  size: 28,
                  color: Theme.of(context).colorScheme.primary,
                )
              : null,
        ),

        // Online indicator for direct messages
        if (!chat.isGroup && chat.participants.isNotEmpty)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: chat.participants.first.isOnline
                    ? AppTheme.online
                    : AppTheme.offline,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).colorScheme.surface,
                  width: 2,
                ),
              ),
            ),
          ),

        // Pin indicator
        if (chat.isPinned)
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.push_pin,
                size: 12,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            chat.name ?? 'Unknown',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: chat.isMuted
                      ? Theme.of(context)
                          .colorScheme
                          .onBackground
                          .withOpacity(0.6)
                      : null,
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        // Muted indicator
        if (chat.isMuted) ...[
          const SizedBox(width: 8),
          Icon(
            Icons.volume_off,
            size: 16,
            color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
          ),
        ],
      ],
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    final lastMessage = chat.lastMessage;

    if (lastMessage == null) {
      return Text(
        chat.isGroup ? 'No messages in group yet' : 'No messages yet',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color:
                  Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
            ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Row(
      children: [
        // Message type indicator
        if (lastMessage.messageType != MessageType.text) ...[
          _getMessageTypeIcon(lastMessage.messageType, context),
          const SizedBox(width: 4),
        ],

        // Message content
        Expanded(
          child: Text(
            _getMessagePreview(lastMessage),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: chat.isMuted
                      ? Theme.of(context)
                          .colorScheme
                          .onBackground
                          .withOpacity(0.6)
                      : Theme.of(context)
                          .colorScheme
                          .onBackground
                          .withOpacity(0.8),
                ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),

        // Edited indicator
        if (lastMessage.isEdited) ...[
          const SizedBox(width: 4),
          Icon(
            Icons.edit,
            size: 12,
            color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
          ),
        ],
      ],
    );
  }

  Widget _buildTrailing(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Time
        Text(
          _formatTime(chat.lastMessage?.createdAt ?? chat.updatedAt),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: chat.isMuted
                    ? Theme.of(context)
                        .colorScheme
                        .onBackground
                        .withOpacity(0.6)
                    : Theme.of(context)
                        .colorScheme
                        .onBackground
                        .withOpacity(0.8),
              ),
        ),

        const SizedBox(height: 4),

        // Unread count badge
        if (chat.unreadCount > 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              chat.unreadCount > 99 ? '99+' : chat.unreadCount.toString(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
      ],
    );
  }

  Widget _getMessageTypeIcon(MessageType type, BuildContext context) {
    switch (type) {
      case MessageType.image:
        return Icon(
          Icons.image,
          size: 16,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        );
      case MessageType.video:
        return Icon(
          Icons.videocam,
          size: 16,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        );
      case MessageType.audio:
        return Icon(
          Icons.audiotrack,
          size: 16,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        );
      case MessageType.file:
        return Icon(
          Icons.attach_file,
          size: 16,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        );
      case MessageType.location:
        return Icon(
          Icons.location_on,
          size: 16,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        );
      case MessageType.contact:
        return Icon(
          Icons.contact_page,
          size: 16,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  String _getMessagePreview(Message message) {
    if (message.messageType != MessageType.text) {
      switch (message.messageType) {
        case MessageType.image:
          return '📷 Photo';
        case MessageType.video:
          return '🎥 Video';
        case MessageType.audio:
          return '🎵 Audio';
        case MessageType.file:
          return '📎 File';
        case MessageType.location:
          return '📍 Location';
        case MessageType.contact:
          return '👤 Contact';
        default:
          return message.content;
      }
    }

    // For text messages, show content
    return message.content;
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 0) {
      return '${dateTime.day}/${dateTime.month}';
    } else if (difference.inHours > 0) {
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'now';
    }
  }
}
