import 'package:hive/hive.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'hive_models.g.dart';

@HiveType(typeId: 0)
class HiveMessage extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String senderId;

  @HiveField(2)
  String? receiverId;

  @HiveField(3)
  String? groupId;

  @HiveField(4)
  String content;

  @HiveField(5)
  int messageType;

  @HiveField(6)
  String? mediaUrl;

  @HiveField(7)
  String? mediaType;

  @HiveField(8)
  int? mediaSize;

  @HiveField(9)
  String? replyToId;

  @HiveField(10)
  bool isEdited;

  @HiveField(11)
  bool isDeleted;

  @HiveField(12)
  String? metadata;

  @HiveField(13)
  DateTime createdAt;

  @HiveField(14)
  DateTime updatedAt;

  @HiveField(15)
  int status;

  @HiveField(16)
  String? senderName;

  @HiveField(17)
  String? senderAvatar;

  HiveMessage({
    required this.id,
    required this.senderId,
    this.receiverId,
    this.groupId,
    required this.content,
    required this.messageType,
    this.mediaUrl,
    this.mediaType,
    this.mediaSize,
    this.replyToId,
    required this.isEdited,
    required this.isDeleted,
    this.metadata,
    required this.createdAt,
    required this.updatedAt,
    required this.status,
    this.senderName,
    this.senderAvatar,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'groupId': groupId,
      'content': content,
      'messageType': messageType,
      'mediaUrl': mediaUrl,
      'mediaType': mediaType,
      'mediaSize': mediaSize,
      'replyToId': replyToId,
      'isEdited': isEdited,
      'isDeleted': isDeleted,
      'metadata': metadata,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'status': status,
      'senderName': senderName,
      'senderAvatar': senderAvatar,
    };
  }

  factory HiveMessage.fromJson(Map<String, dynamic> json) {
    return HiveMessage(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      groupId: json['groupId'],
      content: json['content'],
      messageType: json['messageType'],
      mediaUrl: json['mediaUrl'],
      mediaType: json['mediaType'],
      mediaSize: json['mediaSize'],
      replyToId: json['replyToId'],
      isEdited: json['isEdited'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      metadata: json['metadata'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      status: json['status'] ?? 0,
      senderName: json['senderName'],
      senderAvatar: json['senderAvatar'],
    );
  }
}

@HiveType(typeId: 1)
class HiveChat extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  bool isGroup;

  @HiveField(2)
  String? name;

  @HiveField(3)
  String? avatarUrl;

  @HiveField(4)
  String? lastMessageId;

  @HiveField(5)
  String? lastMessageContent;

  @HiveField(6)
  DateTime? lastMessageTime;

  @HiveField(7)
  int unreadCount;

  @HiveField(8)
  bool isPinned;

  @HiveField(9)
  bool isMuted;

  @HiveField(10)
  DateTime updatedAt;

  @HiveField(11)
  String? participantIds;

  HiveChat({
    required this.id,
    required this.isGroup,
    this.name,
    this.avatarUrl,
    this.lastMessageId,
    this.lastMessageContent,
    this.lastMessageTime,
    required this.unreadCount,
    required this.isPinned,
    required this.isMuted,
    required this.updatedAt,
    this.participantIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isGroup': isGroup,
      'name': name,
      'avatarUrl': avatarUrl,
      'lastMessageId': lastMessageId,
      'lastMessageContent': lastMessageContent,
      'lastMessageTime': lastMessageTime?.toIso8601String(),
      'unreadCount': unreadCount,
      'isPinned': isPinned,
      'isMuted': isMuted,
      'updatedAt': updatedAt.toIso8601String(),
      'participantIds': participantIds,
    };
  }

  factory HiveChat.fromJson(Map<String, dynamic> json) {
    return HiveChat(
      id: json['id'],
      isGroup: json['isGroup'] ?? false,
      name: json['name'],
      avatarUrl: json['avatarUrl'],
      lastMessageId: json['lastMessageId'],
      lastMessageContent: json['lastMessageContent'],
      lastMessageTime: json['lastMessageTime'] != null 
          ? DateTime.parse(json['lastMessageTime']) 
          : null,
      unreadCount: json['unreadCount'] ?? 0,
      isPinned: json['isPinned'] ?? false,
      isMuted: json['isMuted'] ?? false,
      updatedAt: DateTime.parse(json['updatedAt']),
      participantIds: json['participantIds'],
    );
  }
}

enum MessageStatusHive {
  @HiveField(0)
  sending,
  @HiveField(1)
  sent,
  @HiveField(2)
  delivered,
  @HiveField(3)
  read,
  @HiveField(4)
  failed,
}