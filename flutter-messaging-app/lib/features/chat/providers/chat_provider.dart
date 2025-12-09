import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../models/message_model.dart';
import '../models/hive_models.dart';
import '../repositories/message_storage.dart';
import '../repositories/message_repository.dart';
import '../../../core/encryption/encryption_service.dart';
import '../../../core/constants/app_constants.dart';
import '../../auth/providers/auth_provider.dart';

class ChatNotifier extends StateNotifier<AsyncValue<List<Chat>>> {
  final MessageRepository _repository;
  final MessageStorage _storage;
  final EncryptionService _encryption;
  final Ref _ref;

  ChatNotifier(
    this._repository,
    this._storage,
    this._encryption,
    this._ref,
  ) : super(const AsyncValue.loading()) {
    _loadChats();
  }

  Future<void> _loadChats() async {
    try {
      final hiveChats = await _storage.getAllChats();
      final chats = <Chat>[];
      for (final hiveChat in hiveChats) {
        final chat = await _convertHiveChatToChat(hiveChat);
        chats.add(chat);
      }
      state = AsyncValue.data(chats);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> refreshChats() async {
    state = const AsyncValue.loading();
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) return;

      final response = await _repository.getChats();
      final chats = response['chats'] as List<dynamic>;

      // Save to local storage
      for (final chatData in chats) {
        final chat = Chat.fromJson(chatData);
        final hiveChat = _convertChatToHiveChat(chat);
        await _storage.saveChat(hiveChat);
      }

      await _loadChats();
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> sendMessage({
    required String chatId,
    required String content,
    MessageType messageType = MessageType.text,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    String? replyToId,
  }) async {
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) return;

      // Create local message first
      final localMessage = HiveMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        senderId: user.id,
        receiverId: messageType == MessageType.text ? chatId : null,
        groupId: messageType != MessageType.text ? chatId : null,
        content: content,
        messageType: messageType.index,
        mediaUrl: mediaUrl,
        mediaType: mediaType,
        mediaSize: mediaSize,
        replyToId: replyToId,
        isEdited: false,
        isDeleted: false,
        metadata: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        status: 0, // Sending
        senderName: user.displayName,
        senderAvatar: user.avatarUrl,
      );

      await _storage.saveMessage(localMessage);

      // Encrypt message content
      String encryptedContent;
      Map<String, dynamic>? metadata;

      if (messageType == MessageType.text) {
        // For direct messages, encrypt with recipient's public key
        // For group messages, encrypt with group key
        // This is simplified - you'd need to get recipient's public key
        encryptedContent = content; // Temporarily plain text for demo
      } else {
        encryptedContent = content;
      }

      // Send to server
      final response = await _repository.sendMessage(
        receiverId: localMessage.receiverId,
        groupId: localMessage.groupId,
        content: encryptedContent,
        messageType: messageType.name.toUpperCase(),
        mediaUrl: mediaUrl,
        mediaType: mediaType,
        mediaSize: mediaSize,
        replyToId: replyToId,
        metadata: metadata,
      );

      // Update message status
      final serverMessage = Message.fromJson(response);
      await _storage.updateMessageStatus(localMessage.id, 1); // Sent

      // Update local message with server data
      localMessage.id = serverMessage.id;
      await localMessage.save();

      await _loadChats();
    } catch (e) {
      // Update message status to failed
      final user = _ref.read(currentUserProvider);
      if (user != null) {
        final failedMessage = HiveMessage(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          senderId: user.id,
          receiverId: chatId,
          content: content,
          messageType: messageType.index,
          mediaUrl: mediaUrl,
          mediaType: mediaType,
          mediaSize: mediaSize,
          replyToId: replyToId,
          isEdited: false,
          isDeleted: false,
          metadata: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          status: 4, // Failed
          senderName: user.displayName,
          senderAvatar: user.avatarUrl,
        );
        await _storage.saveMessage(failedMessage);
      }
    }
  }

  Future<void> markChatAsRead(String chatId) async {
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) return;

      await _storage.markMessagesAsRead(chatId, user.id);
      await _repository.markMessagesAsRead(chatId);
      await _loadChats();
    } catch (e) {
      // Handle error silently for now
    }
  }

  Future<void> pinChat(String chatId, bool isPinned) async {
    await _storage.pinChat(chatId, isPinned);
    await _loadChats();
  }

  Future<void> muteChat(String chatId, bool isMuted) async {
    await _storage.muteChat(chatId, isMuted);
    await _loadChats();
  }

  Future<void> deleteChat(String chatId) async {
    await _storage.deleteChat(chatId);
    await _loadChats();
  }

  Future<List<HiveMessage>> getMessagesForChat(
    String chatId, {
    int limit = 20,
    String? beforeMessageId,
  }) async {
    return await _storage.getMessagesForChat(
      chatId,
      limit: limit,
      beforeMessageId: beforeMessageId,
    );
  }

  Future<void> deleteMessage(String messageId) async {
    await _storage.deleteMessage(messageId);
    await _repository.deleteMessage(messageId);
    await _loadChats();
  }

  Future<void> editMessage(
    String messageId, {
    String? content,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
  }) async {
    await _storage.updateMessage(
      messageId,
      content: content,
      mediaUrl: mediaUrl,
      mediaType: mediaType,
      mediaSize: mediaSize,
    );

    await _repository.updateMessage(
      messageId,
      content: content,
      mediaUrl: mediaUrl,
      mediaType: mediaType,
      mediaSize: mediaSize,
    );
  }

  Future<Chat> _convertHiveChatToChat(HiveChat hiveChat) async {
    final lastMessage = hiveChat.lastMessageContent != null
        ? HiveMessage(
            id: hiveChat.lastMessageId!,
            senderId: '',
            content: hiveChat.lastMessageContent!,
            messageType: 0,
            isEdited: false,
            isDeleted: false,
            createdAt: hiveChat.lastMessageTime ?? DateTime.now(),
            updatedAt: hiveChat.lastMessageTime ?? DateTime.now(),
            status: 1,
          )
        : null;

    return Chat(
      id: hiveChat.id,
      isGroup: hiveChat.isGroup,
      name: hiveChat.name,
      avatarUrl: hiveChat.avatarUrl,
      lastMessage: lastMessage != null
          ? Message(
              id: lastMessage.id,
              senderId: lastMessage.senderId,
              content: lastMessage.content,
              messageType: MessageType.values[lastMessage.messageType],
              createdAt: lastMessage.createdAt,
              updatedAt: lastMessage.updatedAt,
            )
          : null,
      unreadCount: await hiveChat.unreadCount,
      isPinned: hiveChat.isPinned,
      isMuted: hiveChat.isMuted,
      updatedAt: hiveChat.updatedAt,
    );
  }

  HiveChat _convertChatToHiveChat(Chat chat) {
    return HiveChat(
      id: chat.id,
      isGroup: chat.isGroup,
      name: chat.name,
      avatarUrl: chat.avatarUrl,
      lastMessageId: chat.lastMessage?.id,
      lastMessageContent: chat.lastMessage?.content,
      lastMessageTime: chat.lastMessage?.createdAt,
      unreadCount: chat.unreadCount,
      isPinned: chat.isPinned,
      isMuted: chat.isMuted,
      updatedAt: chat.updatedAt,
      participantIds: null, // You might want to store participant IDs
    );
  }
}

class MessageNotifier extends StateNotifier<AsyncValue<List<HiveMessage>>> {
  final MessageStorage _storage;
  final MessageRepository _repository;
  final EncryptionService _encryption;
  final Ref _ref;

  MessageNotifier(
    this._storage,
    this._repository,
    this._encryption,
    this._ref,
  ) : super(const AsyncValue.loading());

  Future<void> loadMessages(String chatId, {bool refresh = false}) async {
    if (!refresh && state.value?.isNotEmpty == true) return;

    state = const AsyncValue.loading();
    try {
      final messages = await _storage.getMessagesForChat(chatId);
      state = AsyncValue.data(messages);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> loadMoreMessages(String chatId) async {
    final currentMessages = state.value ?? [];
    if (currentMessages.isEmpty) return;

    final oldestMessage = currentMessages.first;
    final moreMessages = await _storage.getMessagesForChat(
      chatId,
      beforeMessageId: oldestMessage.id,
    );

    if (moreMessages.isNotEmpty) {
      state = AsyncValue.data([...moreMessages, ...currentMessages]);
    }
  }

  Future<void> addMessage(HiveMessage message) async {
    await _storage.saveMessage(message);

    final currentMessages = state.value ?? [];
    state = AsyncValue.data([...currentMessages, message]);
  }

  Future<void> updateMessageStatus(String messageId, int status) async {
    await _storage.updateMessageStatus(messageId, status);

    final currentMessages = state.value ?? [];
    final updatedMessages = currentMessages.map((message) {
      if (message.id == messageId) {
        message.status = status;
        return message;
      }
      return message;
    }).toList();

    state = AsyncValue.data(updatedMessages);
  }

  Future<void> deleteMessage(String messageId) async {
    await _storage.deleteMessage(messageId);

    final currentMessages = state.value ?? [];
    final updatedMessages =
        currentMessages.where((message) => message.id != messageId).toList();
    state = AsyncValue.data(updatedMessages);
  }
}

// Providers
final messageStorageProvider =
    Provider<MessageStorage>((ref) => MessageStorage());

final messageRepositoryProvider =
    Provider<MessageRepository>((ref) => MessageRepository());

final encryptionServiceProvider =
    Provider<EncryptionService>((ref) => EncryptionService.instance);

final chatProvider =
    StateNotifierProvider<ChatNotifier, AsyncValue<List<Chat>>>((ref) {
  return ChatNotifier(
    ref.read(messageRepositoryProvider),
    ref.read(messageStorageProvider),
    ref.read(encryptionServiceProvider),
    ref,
  );
});

final messageProvider = StateNotifierProvider.family<MessageNotifier,
    AsyncValue<List<HiveMessage>>, String>(
  (ref, chatId) {
    return MessageNotifier(
      ref.read(messageStorageProvider),
      ref.read(messageRepositoryProvider),
      ref.read(encryptionServiceProvider),
      ref,
    );
  },
);

final unreadCountProvider = Provider<int>((ref) {
  final chats = ref.watch(chatProvider);
  return chats.maybeWhen(
    data: (chatList) => chatList.fold(0, (sum, chat) => sum + chat.unreadCount),
    orElse: () => 0,
  );
});

final typingUsersProvider = StateProvider<Set<String>>((ref) => <String>{});
