import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

@freezed
class Message with _$Message {
  const factory Message({
    required String id,
    required String senderId,
    String? receiverId,
    String? groupId,
    required String content,
    @Default(MessageType.text)
    @JsonKey(name: 'messageType')
    MessageType messageType,
    String? mediaUrl,
    String? mediaType,
    String? mediaSize,
    String? replyToId,
    @Default(false) @JsonKey(name: 'isEdited') bool isEdited,
    @Default(false) @JsonKey(name: 'isDeleted') bool isDeleted,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    MessageSender? sender,
    MessageReply? replyTo,
    @Default([])
    @JsonKey(name: 'readReceipts')
    List<MessageReadReceipt> readReceipts,
    @Default([]) @JsonKey(name: 'reactions') List<MessageReaction> reactions,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);
}

@freezed
class MessageSender with _$MessageSender {
  const factory MessageSender({
    required String id,
    String? username,
    required String displayName,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isOnline') bool isOnline,
  }) = _MessageSender;

  factory MessageSender.fromJson(Map<String, dynamic> json) =>
      _$MessageSenderFromJson(json);
}

@freezed
class MessageReply with _$MessageReply {
  const factory MessageReply({
    required String id,
    required String content,
    @Default(MessageType.text)
    @JsonKey(name: 'messageType')
    MessageType messageType,
    required MessageSender sender,
  }) = _MessageReply;

  factory MessageReply.fromJson(Map<String, dynamic> json) =>
      _$MessageReplyFromJson(json);
}

@freezed
class MessageReadReceipt with _$MessageReadReceipt {
  const factory MessageReadReceipt({
    required String userId,
    @JsonKey(name: 'readAt') required DateTime readAt,
  }) = _MessageReadReceipt;

  factory MessageReadReceipt.fromJson(Map<String, dynamic> json) =>
      _$MessageReadReceiptFromJson(json);
}

@freezed
class MessageReaction with _$MessageReaction {
  const factory MessageReaction({
    required String userId,
    required String emoji,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
  }) = _MessageReaction;

  factory MessageReaction.fromJson(Map<String, dynamic> json) =>
      _$MessageReactionFromJson(json);
}

enum MessageType {
  @JsonValue('TEXT')
  text,
  @JsonValue('IMAGE')
  image,
  @JsonValue('VIDEO')
  video,
  @JsonValue('AUDIO')
  audio,
  @JsonValue('FILE')
  file,
  @JsonValue('LOCATION')
  location,
  @JsonValue('CONTACT')
  contact,
  @JsonValue('SYSTEM')
  system,
}

enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
  failed,
}

@freezed
class Chat with _$Chat {
  const factory Chat({
    required String id,
    @Default(false) @JsonKey(name: 'isGroup') bool isGroup,
    String? name,
    String? avatarUrl,
    @JsonKey(name: 'lastMessage') Message? lastMessage,
    @Default(0) @JsonKey(name: 'unreadCount') int unreadCount,
    @Default(false) @JsonKey(name: 'isPinned') bool isPinned,
    @Default(false) @JsonKey(name: 'isMuted') bool isMuted,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    @Default([])
    @JsonKey(name: 'participants')
    List<ChatParticipant> participants,
  }) = _Chat;

  factory Chat.fromJson(Map<String, dynamic> json) => _$ChatFromJson(json);
}

@freezed
class ChatParticipant with _$ChatParticipant {
  const factory ChatParticipant({
    required String userId,
    required String displayName,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isOnline') bool isOnline,
    @JsonKey(name: 'lastSeen') DateTime? lastSeen,
  }) = _ChatParticipant;

  factory ChatParticipant.fromJson(Map<String, dynamic> json) =>
      _$ChatParticipantFromJson(json);
}
