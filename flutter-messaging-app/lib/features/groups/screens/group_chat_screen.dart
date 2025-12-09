import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../chat/screens/chat_screen.dart';
import '../../../core/constants/app_constants.dart';

class GroupChatScreen extends ConsumerWidget {
  final String groupId;

  const GroupChatScreen({
    super.key,
    required this.groupId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ChatScreen(
      chatId: groupId,
      isGroup: true,
      name: 'Group Name', // TODO: Get actual group name
      avatarUrl: null, // TODO: Get actual group avatar
    );
  }
}
