import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import '../models/hive_models.dart';
import '../../../core/constants/app_constants.dart';

@singleton
class MessageStorage {
  late Box<HiveMessage> _messageBox;
  late Box<HiveChat> _chatBox;

  Future<void> init() async {
    // Register Hive adapters
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(HiveMessageAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(HiveChatAdapter());
    }

    // Open boxes
    _messageBox = await Hive.openBox<HiveMessage>(AppConstants.messagesBox);
    _chatBox = await Hive.openBox<HiveChat>(AppConstants.chatsBox);
  }

  // Chat operations
  Future<List<HiveChat>> getAllChats() async {
    final chats = _chatBox.values.toList();
    chats.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return chats;
  }

  Future<HiveChat?> getChatById(String chatId) async {
    return _chatBox.get(chatId);
  }

  Future<void> saveChat(HiveChat chat) async {
    await _chatBox.put(chat.id, chat);
  }

  Future<void> deleteChat(String chatId) async {
    await _chatBox.delete(chatId);

    // Also delete all messages for this chat
    final messages = _messageBox.values
        .where((message) =>
            message.receiverId == chatId || message.groupId == chatId)
        .toList();

    for (final message in messages) {
      await message.delete();
    }
  }

  Future<void> updateChatUnreadCount(String chatId, int count) async {
    final chat = await getChatById(chatId);
    if (chat != null) {
      await chat.unreadCount; // Ensure it's loaded if lazy
      chat.unreadCount = count;
      await chat.save();
    }
  }

  Future<void> pinChat(String chatId, bool isPinned) async {
    final chat = await getChatById(chatId);
    if (chat != null) {
      chat.isPinned = isPinned;
      await chat.save();
    }
  }

  Future<void> muteChat(String chatId, bool isMuted) async {
    final chat = await getChatById(chatId);
    if (chat != null) {
      chat.isMuted = isMuted;
      await chat.save();
    }
  }

  // Message operations
  Future<List<HiveMessage>> getMessagesForChat(
    String chatId, {
    int limit = 20,
    String? beforeMessageId,
  }) async {
    final messages = _messageBox.values
        .where((message) =>
            message.receiverId == chatId || message.groupId == chatId)
        .toList();

    messages.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    if (beforeMessageId != null) {
      final beforeIndex = messages.indexWhere((m) => m.id == beforeMessageId);
      if (beforeIndex != -1) {
        messages.removeRange(0, beforeIndex + 1);
      }
    }

    if (messages.length > limit) {
      messages.removeRange(limit, messages.length);
    }

    return messages.reversed.toList(); // Return in chronological order
  }

  Future<HiveMessage?> getMessageById(String messageId) async {
    try {
      return _messageBox.values
          .firstWhere((message) => message.id == messageId);
    } catch (e) {
      return null;
    }
  }

  Future<void> saveMessage(HiveMessage message) async {
    await _messageBox.put(message.id, message);

    // Update chat's last message
    await _updateChatLastMessage(message);
  }

  Future<void> updateMessageStatus(String messageId, int status) async {
    final message = await getMessageById(messageId);
    if (message != null) {
      message.status = status;
      await message.save();
    }
  }

  Future<void> markMessagesAsRead(String chatId, String userId) async {
    final messages = _messageBox.values
        .where((message) =>
                (message.receiverId == chatId || message.groupId == chatId) &&
                message.senderId != userId &&
                message.status < 3 // Not read yet
            )
        .toList();

    for (final message in messages) {
      message.status = 3; // Read
      await message.save();
    }

    // Update unread count
    final chat = await getChatById(chatId);
    if (chat != null) {
      chat.unreadCount = 0;
      await chat.save();
    }
  }

  Future<void> deleteMessage(String messageId) async {
    final message = await getMessageById(messageId);
    if (message != null) {
      message.isDeleted = true;
      await message.save();
    }
  }

  Future<void> updateMessage(
    String messageId, {
    String? content,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
  }) async {
    final message = await getMessageById(messageId);
    if (message != null) {
      if (content != null) message.content = content;
      if (mediaUrl != null) message.mediaUrl = mediaUrl;
      if (mediaType != null) message.mediaType = mediaType;
      if (mediaSize != null) message.mediaSize = mediaSize;

      message.isEdited = true;
      message.updatedAt = DateTime.now();

      await message.save();
    }
  }

  Future<List<HiveMessage>> searchMessages(String query) async {
    final allMessages = _messageBox.values.toList();

    return allMessages
        .where((message) =>
            !message.isDeleted &&
            message.content.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  Future<int> getUnreadMessageCount() async {
    final chats = _chatBox.values.toList();
    int sum = 0;
    for (final chat in chats) {
      sum += await chat.unreadCount;
    }
    return sum;
  }

  Future<void> clearAllData() async {
    await _messageBox.clear();
    await _chatBox.clear();
  }

  Future<void> clearChatMessages(String chatId) async {
    final messages = _messageBox.values
        .where((message) =>
            message.receiverId == chatId || message.groupId == chatId)
        .toList();

    for (final message in messages) {
      await message.delete();
    }
  }

  // Private helper methods
  Future<void> _updateChatLastMessage(HiveMessage message) async {
    final chatId = message.receiverId ?? message.groupId;
    if (chatId == null) return;

    final chat = await getChatById(chatId);
    if (chat != null) {
      chat.lastMessageId = message.id;
      chat.lastMessageContent = message.content;
      chat.lastMessageTime = message.createdAt;
      chat.updatedAt = DateTime.now();

      // Increment unread count if not from current user
      // Note: You'll need to pass current user ID here
      // For now, we'll assume we need to increment
      // chat.unreadCount = (await chat.unreadCount) + 1;

      await chat.save();
    } else {
      // Create new chat if it doesn't exist
      final newChat = HiveChat(
        id: chatId,
        isGroup: message.groupId != null,
        lastMessageId: message.id,
        lastMessageContent: message.content,
        lastMessageTime: message.createdAt,
        unreadCount: 1, // First message
        isPinned: false,
        isMuted: false,
        updatedAt: DateTime.now(),
      );
      await saveChat(newChat);
    }
  }

  // Statistics and analytics
  Future<Map<String, dynamic>> getChatStatistics() async {
    final totalMessages = _messageBox.values.length;
    final totalChats = _chatBox.values.length;
    final unreadCount = await getUnreadMessageCount();

    final messagesByType = <int, int>{};
    for (final message in _messageBox.values) {
      messagesByType[message.messageType] =
          (messagesByType[message.messageType] ?? 0) + 1;
    }

    return {
      'totalMessages': totalMessages,
      'totalChats': totalChats,
      'unreadCount': unreadCount,
      'messagesByType': messagesByType,
    };
  }

  // Export/Import functionality
  Future<Map<String, dynamic>> exportData() async {
    final messages = _messageBox.values.map((m) => m.toJson()).toList();
    final chats = _chatBox.values.map((c) => c.toJson()).toList();

    return {
      'messages': messages,
      'chats': chats,
      'exportedAt': DateTime.now().toIso8601String(),
    };
  }

  Future<void> importData(Map<String, dynamic> data) async {
    final messages = (data['messages'] as List?)
            ?.map((m) => HiveMessage.fromJson(m as Map<String, dynamic>))
            .toList() ??
        [];

    final chats = (data['chats'] as List?)
            ?.map((c) => HiveChat.fromJson(c as Map<String, dynamic>))
            .toList() ??
        [];

    // Clear existing data
    await clearAllData();

    // Import chats first
    for (final chat in chats) {
      await saveChat(chat);
    }

    // Then import messages
    for (final message in messages) {
      await saveMessage(message);
    }
  }
}
