// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Message _$MessageFromJson(Map<String, dynamic> json) {
  return _Message.fromJson(json);
}

/// @nodoc
mixin _$Message {
  String get id => throw _privateConstructorUsedError;
  String get senderId => throw _privateConstructorUsedError;
  String? get receiverId => throw _privateConstructorUsedError;
  String? get groupId => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'messageType')
  MessageType get messageType => throw _privateConstructorUsedError;
  String? get mediaUrl => throw _privateConstructorUsedError;
  String? get mediaType => throw _privateConstructorUsedError;
  String? get mediaSize => throw _privateConstructorUsedError;
  String? get replyToId => throw _privateConstructorUsedError;
  @JsonKey(name: 'isEdited')
  bool get isEdited => throw _privateConstructorUsedError;
  @JsonKey(name: 'isDeleted')
  bool get isDeleted => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt => throw _privateConstructorUsedError;
  MessageSender? get sender => throw _privateConstructorUsedError;
  MessageReply? get replyTo => throw _privateConstructorUsedError;
  @JsonKey(name: 'readReceipts')
  List<MessageReadReceipt> get readReceipts =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'reactions')
  List<MessageReaction> get reactions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageCopyWith<Message> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageCopyWith<$Res> {
  factory $MessageCopyWith(Message value, $Res Function(Message) then) =
      _$MessageCopyWithImpl<$Res, Message>;
  @useResult
  $Res call(
      {String id,
      String senderId,
      String? receiverId,
      String? groupId,
      String content,
      @JsonKey(name: 'messageType') MessageType messageType,
      String? mediaUrl,
      String? mediaType,
      String? mediaSize,
      String? replyToId,
      @JsonKey(name: 'isEdited') bool isEdited,
      @JsonKey(name: 'isDeleted') bool isDeleted,
      Map<String, dynamic>? metadata,
      @JsonKey(name: 'createdAt') DateTime createdAt,
      @JsonKey(name: 'updatedAt') DateTime updatedAt,
      MessageSender? sender,
      MessageReply? replyTo,
      @JsonKey(name: 'readReceipts') List<MessageReadReceipt> readReceipts,
      @JsonKey(name: 'reactions') List<MessageReaction> reactions});

  $MessageSenderCopyWith<$Res>? get sender;
  $MessageReplyCopyWith<$Res>? get replyTo;
}

/// @nodoc
class _$MessageCopyWithImpl<$Res, $Val extends Message>
    implements $MessageCopyWith<$Res> {
  _$MessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? senderId = null,
    Object? receiverId = freezed,
    Object? groupId = freezed,
    Object? content = null,
    Object? messageType = null,
    Object? mediaUrl = freezed,
    Object? mediaType = freezed,
    Object? mediaSize = freezed,
    Object? replyToId = freezed,
    Object? isEdited = null,
    Object? isDeleted = null,
    Object? metadata = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? sender = freezed,
    Object? replyTo = freezed,
    Object? readReceipts = null,
    Object? reactions = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      receiverId: freezed == receiverId
          ? _value.receiverId
          : receiverId // ignore: cast_nullable_to_non_nullable
              as String?,
      groupId: freezed == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _value.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as MessageType,
      mediaUrl: freezed == mediaUrl
          ? _value.mediaUrl
          : mediaUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      mediaType: freezed == mediaType
          ? _value.mediaType
          : mediaType // ignore: cast_nullable_to_non_nullable
              as String?,
      mediaSize: freezed == mediaSize
          ? _value.mediaSize
          : mediaSize // ignore: cast_nullable_to_non_nullable
              as String?,
      replyToId: freezed == replyToId
          ? _value.replyToId
          : replyToId // ignore: cast_nullable_to_non_nullable
              as String?,
      isEdited: null == isEdited
          ? _value.isEdited
          : isEdited // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sender: freezed == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as MessageSender?,
      replyTo: freezed == replyTo
          ? _value.replyTo
          : replyTo // ignore: cast_nullable_to_non_nullable
              as MessageReply?,
      readReceipts: null == readReceipts
          ? _value.readReceipts
          : readReceipts // ignore: cast_nullable_to_non_nullable
              as List<MessageReadReceipt>,
      reactions: null == reactions
          ? _value.reactions
          : reactions // ignore: cast_nullable_to_non_nullable
              as List<MessageReaction>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageSenderCopyWith<$Res>? get sender {
    if (_value.sender == null) {
      return null;
    }

    return $MessageSenderCopyWith<$Res>(_value.sender!, (value) {
      return _then(_value.copyWith(sender: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageReplyCopyWith<$Res>? get replyTo {
    if (_value.replyTo == null) {
      return null;
    }

    return $MessageReplyCopyWith<$Res>(_value.replyTo!, (value) {
      return _then(_value.copyWith(replyTo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MessageImplCopyWith<$Res> implements $MessageCopyWith<$Res> {
  factory _$$MessageImplCopyWith(
          _$MessageImpl value, $Res Function(_$MessageImpl) then) =
      __$$MessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String senderId,
      String? receiverId,
      String? groupId,
      String content,
      @JsonKey(name: 'messageType') MessageType messageType,
      String? mediaUrl,
      String? mediaType,
      String? mediaSize,
      String? replyToId,
      @JsonKey(name: 'isEdited') bool isEdited,
      @JsonKey(name: 'isDeleted') bool isDeleted,
      Map<String, dynamic>? metadata,
      @JsonKey(name: 'createdAt') DateTime createdAt,
      @JsonKey(name: 'updatedAt') DateTime updatedAt,
      MessageSender? sender,
      MessageReply? replyTo,
      @JsonKey(name: 'readReceipts') List<MessageReadReceipt> readReceipts,
      @JsonKey(name: 'reactions') List<MessageReaction> reactions});

  @override
  $MessageSenderCopyWith<$Res>? get sender;
  @override
  $MessageReplyCopyWith<$Res>? get replyTo;
}

/// @nodoc
class __$$MessageImplCopyWithImpl<$Res>
    extends _$MessageCopyWithImpl<$Res, _$MessageImpl>
    implements _$$MessageImplCopyWith<$Res> {
  __$$MessageImplCopyWithImpl(
      _$MessageImpl _value, $Res Function(_$MessageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? senderId = null,
    Object? receiverId = freezed,
    Object? groupId = freezed,
    Object? content = null,
    Object? messageType = null,
    Object? mediaUrl = freezed,
    Object? mediaType = freezed,
    Object? mediaSize = freezed,
    Object? replyToId = freezed,
    Object? isEdited = null,
    Object? isDeleted = null,
    Object? metadata = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? sender = freezed,
    Object? replyTo = freezed,
    Object? readReceipts = null,
    Object? reactions = null,
  }) {
    return _then(_$MessageImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      receiverId: freezed == receiverId
          ? _value.receiverId
          : receiverId // ignore: cast_nullable_to_non_nullable
              as String?,
      groupId: freezed == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String?,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _value.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as MessageType,
      mediaUrl: freezed == mediaUrl
          ? _value.mediaUrl
          : mediaUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      mediaType: freezed == mediaType
          ? _value.mediaType
          : mediaType // ignore: cast_nullable_to_non_nullable
              as String?,
      mediaSize: freezed == mediaSize
          ? _value.mediaSize
          : mediaSize // ignore: cast_nullable_to_non_nullable
              as String?,
      replyToId: freezed == replyToId
          ? _value.replyToId
          : replyToId // ignore: cast_nullable_to_non_nullable
              as String?,
      isEdited: null == isEdited
          ? _value.isEdited
          : isEdited // ignore: cast_nullable_to_non_nullable
              as bool,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sender: freezed == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as MessageSender?,
      replyTo: freezed == replyTo
          ? _value.replyTo
          : replyTo // ignore: cast_nullable_to_non_nullable
              as MessageReply?,
      readReceipts: null == readReceipts
          ? _value._readReceipts
          : readReceipts // ignore: cast_nullable_to_non_nullable
              as List<MessageReadReceipt>,
      reactions: null == reactions
          ? _value._reactions
          : reactions // ignore: cast_nullable_to_non_nullable
              as List<MessageReaction>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageImpl implements _Message {
  const _$MessageImpl(
      {required this.id,
      required this.senderId,
      this.receiverId,
      this.groupId,
      required this.content,
      @JsonKey(name: 'messageType') this.messageType = MessageType.text,
      this.mediaUrl,
      this.mediaType,
      this.mediaSize,
      this.replyToId,
      @JsonKey(name: 'isEdited') this.isEdited = false,
      @JsonKey(name: 'isDeleted') this.isDeleted = false,
      final Map<String, dynamic>? metadata,
      @JsonKey(name: 'createdAt') required this.createdAt,
      @JsonKey(name: 'updatedAt') required this.updatedAt,
      this.sender,
      this.replyTo,
      @JsonKey(name: 'readReceipts')
      final List<MessageReadReceipt> readReceipts = const [],
      @JsonKey(name: 'reactions')
      final List<MessageReaction> reactions = const []})
      : _metadata = metadata,
        _readReceipts = readReceipts,
        _reactions = reactions;

  factory _$MessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageImplFromJson(json);

  @override
  final String id;
  @override
  final String senderId;
  @override
  final String? receiverId;
  @override
  final String? groupId;
  @override
  final String content;
  @override
  @JsonKey(name: 'messageType')
  final MessageType messageType;
  @override
  final String? mediaUrl;
  @override
  final String? mediaType;
  @override
  final String? mediaSize;
  @override
  final String? replyToId;
  @override
  @JsonKey(name: 'isEdited')
  final bool isEdited;
  @override
  @JsonKey(name: 'isDeleted')
  final bool isDeleted;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey(name: 'createdAt')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;
  @override
  final MessageSender? sender;
  @override
  final MessageReply? replyTo;
  final List<MessageReadReceipt> _readReceipts;
  @override
  @JsonKey(name: 'readReceipts')
  List<MessageReadReceipt> get readReceipts {
    if (_readReceipts is EqualUnmodifiableListView) return _readReceipts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_readReceipts);
  }

  final List<MessageReaction> _reactions;
  @override
  @JsonKey(name: 'reactions')
  List<MessageReaction> get reactions {
    if (_reactions is EqualUnmodifiableListView) return _reactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reactions);
  }

  @override
  String toString() {
    return 'Message(id: $id, senderId: $senderId, receiverId: $receiverId, groupId: $groupId, content: $content, messageType: $messageType, mediaUrl: $mediaUrl, mediaType: $mediaType, mediaSize: $mediaSize, replyToId: $replyToId, isEdited: $isEdited, isDeleted: $isDeleted, metadata: $metadata, createdAt: $createdAt, updatedAt: $updatedAt, sender: $sender, replyTo: $replyTo, readReceipts: $readReceipts, reactions: $reactions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.receiverId, receiverId) ||
                other.receiverId == receiverId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.messageType, messageType) ||
                other.messageType == messageType) &&
            (identical(other.mediaUrl, mediaUrl) ||
                other.mediaUrl == mediaUrl) &&
            (identical(other.mediaType, mediaType) ||
                other.mediaType == mediaType) &&
            (identical(other.mediaSize, mediaSize) ||
                other.mediaSize == mediaSize) &&
            (identical(other.replyToId, replyToId) ||
                other.replyToId == replyToId) &&
            (identical(other.isEdited, isEdited) ||
                other.isEdited == isEdited) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.sender, sender) || other.sender == sender) &&
            (identical(other.replyTo, replyTo) || other.replyTo == replyTo) &&
            const DeepCollectionEquality()
                .equals(other._readReceipts, _readReceipts) &&
            const DeepCollectionEquality()
                .equals(other._reactions, _reactions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        senderId,
        receiverId,
        groupId,
        content,
        messageType,
        mediaUrl,
        mediaType,
        mediaSize,
        replyToId,
        isEdited,
        isDeleted,
        const DeepCollectionEquality().hash(_metadata),
        createdAt,
        updatedAt,
        sender,
        replyTo,
        const DeepCollectionEquality().hash(_readReceipts),
        const DeepCollectionEquality().hash(_reactions)
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageImplCopyWith<_$MessageImpl> get copyWith =>
      __$$MessageImplCopyWithImpl<_$MessageImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageImplToJson(
      this,
    );
  }
}

abstract class _Message implements Message {
  const factory _Message(
          {required final String id,
          required final String senderId,
          final String? receiverId,
          final String? groupId,
          required final String content,
          @JsonKey(name: 'messageType') final MessageType messageType,
          final String? mediaUrl,
          final String? mediaType,
          final String? mediaSize,
          final String? replyToId,
          @JsonKey(name: 'isEdited') final bool isEdited,
          @JsonKey(name: 'isDeleted') final bool isDeleted,
          final Map<String, dynamic>? metadata,
          @JsonKey(name: 'createdAt') required final DateTime createdAt,
          @JsonKey(name: 'updatedAt') required final DateTime updatedAt,
          final MessageSender? sender,
          final MessageReply? replyTo,
          @JsonKey(name: 'readReceipts')
          final List<MessageReadReceipt> readReceipts,
          @JsonKey(name: 'reactions') final List<MessageReaction> reactions}) =
      _$MessageImpl;

  factory _Message.fromJson(Map<String, dynamic> json) = _$MessageImpl.fromJson;

  @override
  String get id;
  @override
  String get senderId;
  @override
  String? get receiverId;
  @override
  String? get groupId;
  @override
  String get content;
  @override
  @JsonKey(name: 'messageType')
  MessageType get messageType;
  @override
  String? get mediaUrl;
  @override
  String? get mediaType;
  @override
  String? get mediaSize;
  @override
  String? get replyToId;
  @override
  @JsonKey(name: 'isEdited')
  bool get isEdited;
  @override
  @JsonKey(name: 'isDeleted')
  bool get isDeleted;
  @override
  Map<String, dynamic>? get metadata;
  @override
  @JsonKey(name: 'createdAt')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt;
  @override
  MessageSender? get sender;
  @override
  MessageReply? get replyTo;
  @override
  @JsonKey(name: 'readReceipts')
  List<MessageReadReceipt> get readReceipts;
  @override
  @JsonKey(name: 'reactions')
  List<MessageReaction> get reactions;
  @override
  @JsonKey(ignore: true)
  _$$MessageImplCopyWith<_$MessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MessageSender _$MessageSenderFromJson(Map<String, dynamic> json) {
  return _MessageSender.fromJson(json);
}

/// @nodoc
mixin _$MessageSender {
  String get id => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'isOnline')
  bool get isOnline => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageSenderCopyWith<MessageSender> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageSenderCopyWith<$Res> {
  factory $MessageSenderCopyWith(
          MessageSender value, $Res Function(MessageSender) then) =
      _$MessageSenderCopyWithImpl<$Res, MessageSender>;
  @useResult
  $Res call(
      {String id,
      String? username,
      String displayName,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline});
}

/// @nodoc
class _$MessageSenderCopyWithImpl<$Res, $Val extends MessageSender>
    implements $MessageSenderCopyWith<$Res> {
  _$MessageSenderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = freezed,
    Object? displayName = null,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: null == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageSenderImplCopyWith<$Res>
    implements $MessageSenderCopyWith<$Res> {
  factory _$$MessageSenderImplCopyWith(
          _$MessageSenderImpl value, $Res Function(_$MessageSenderImpl) then) =
      __$$MessageSenderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? username,
      String displayName,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline});
}

/// @nodoc
class __$$MessageSenderImplCopyWithImpl<$Res>
    extends _$MessageSenderCopyWithImpl<$Res, _$MessageSenderImpl>
    implements _$$MessageSenderImplCopyWith<$Res> {
  __$$MessageSenderImplCopyWithImpl(
      _$MessageSenderImpl _value, $Res Function(_$MessageSenderImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = freezed,
    Object? displayName = null,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
  }) {
    return _then(_$MessageSenderImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: null == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageSenderImpl implements _MessageSender {
  const _$MessageSenderImpl(
      {required this.id,
      this.username,
      required this.displayName,
      this.avatarUrl,
      @JsonKey(name: 'isOnline') this.isOnline = false});

  factory _$MessageSenderImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageSenderImplFromJson(json);

  @override
  final String id;
  @override
  final String? username;
  @override
  final String displayName;
  @override
  final String? avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  final bool isOnline;

  @override
  String toString() {
    return 'MessageSender(id: $id, username: $username, displayName: $displayName, avatarUrl: $avatarUrl, isOnline: $isOnline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageSenderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, username, displayName, avatarUrl, isOnline);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageSenderImplCopyWith<_$MessageSenderImpl> get copyWith =>
      __$$MessageSenderImplCopyWithImpl<_$MessageSenderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageSenderImplToJson(
      this,
    );
  }
}

abstract class _MessageSender implements MessageSender {
  const factory _MessageSender(
      {required final String id,
      final String? username,
      required final String displayName,
      final String? avatarUrl,
      @JsonKey(name: 'isOnline') final bool isOnline}) = _$MessageSenderImpl;

  factory _MessageSender.fromJson(Map<String, dynamic> json) =
      _$MessageSenderImpl.fromJson;

  @override
  String get id;
  @override
  String? get username;
  @override
  String get displayName;
  @override
  String? get avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  bool get isOnline;
  @override
  @JsonKey(ignore: true)
  _$$MessageSenderImplCopyWith<_$MessageSenderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MessageReply _$MessageReplyFromJson(Map<String, dynamic> json) {
  return _MessageReply.fromJson(json);
}

/// @nodoc
mixin _$MessageReply {
  String get id => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  @JsonKey(name: 'messageType')
  MessageType get messageType => throw _privateConstructorUsedError;
  MessageSender get sender => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageReplyCopyWith<MessageReply> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageReplyCopyWith<$Res> {
  factory $MessageReplyCopyWith(
          MessageReply value, $Res Function(MessageReply) then) =
      _$MessageReplyCopyWithImpl<$Res, MessageReply>;
  @useResult
  $Res call(
      {String id,
      String content,
      @JsonKey(name: 'messageType') MessageType messageType,
      MessageSender sender});

  $MessageSenderCopyWith<$Res> get sender;
}

/// @nodoc
class _$MessageReplyCopyWithImpl<$Res, $Val extends MessageReply>
    implements $MessageReplyCopyWith<$Res> {
  _$MessageReplyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? messageType = null,
    Object? sender = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _value.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as MessageType,
      sender: null == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as MessageSender,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageSenderCopyWith<$Res> get sender {
    return $MessageSenderCopyWith<$Res>(_value.sender, (value) {
      return _then(_value.copyWith(sender: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MessageReplyImplCopyWith<$Res>
    implements $MessageReplyCopyWith<$Res> {
  factory _$$MessageReplyImplCopyWith(
          _$MessageReplyImpl value, $Res Function(_$MessageReplyImpl) then) =
      __$$MessageReplyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String content,
      @JsonKey(name: 'messageType') MessageType messageType,
      MessageSender sender});

  @override
  $MessageSenderCopyWith<$Res> get sender;
}

/// @nodoc
class __$$MessageReplyImplCopyWithImpl<$Res>
    extends _$MessageReplyCopyWithImpl<$Res, _$MessageReplyImpl>
    implements _$$MessageReplyImplCopyWith<$Res> {
  __$$MessageReplyImplCopyWithImpl(
      _$MessageReplyImpl _value, $Res Function(_$MessageReplyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? content = null,
    Object? messageType = null,
    Object? sender = null,
  }) {
    return _then(_$MessageReplyImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      messageType: null == messageType
          ? _value.messageType
          : messageType // ignore: cast_nullable_to_non_nullable
              as MessageType,
      sender: null == sender
          ? _value.sender
          : sender // ignore: cast_nullable_to_non_nullable
              as MessageSender,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageReplyImpl implements _MessageReply {
  const _$MessageReplyImpl(
      {required this.id,
      required this.content,
      @JsonKey(name: 'messageType') this.messageType = MessageType.text,
      required this.sender});

  factory _$MessageReplyImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageReplyImplFromJson(json);

  @override
  final String id;
  @override
  final String content;
  @override
  @JsonKey(name: 'messageType')
  final MessageType messageType;
  @override
  final MessageSender sender;

  @override
  String toString() {
    return 'MessageReply(id: $id, content: $content, messageType: $messageType, sender: $sender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageReplyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.messageType, messageType) ||
                other.messageType == messageType) &&
            (identical(other.sender, sender) || other.sender == sender));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, content, messageType, sender);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageReplyImplCopyWith<_$MessageReplyImpl> get copyWith =>
      __$$MessageReplyImplCopyWithImpl<_$MessageReplyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageReplyImplToJson(
      this,
    );
  }
}

abstract class _MessageReply implements MessageReply {
  const factory _MessageReply(
      {required final String id,
      required final String content,
      @JsonKey(name: 'messageType') final MessageType messageType,
      required final MessageSender sender}) = _$MessageReplyImpl;

  factory _MessageReply.fromJson(Map<String, dynamic> json) =
      _$MessageReplyImpl.fromJson;

  @override
  String get id;
  @override
  String get content;
  @override
  @JsonKey(name: 'messageType')
  MessageType get messageType;
  @override
  MessageSender get sender;
  @override
  @JsonKey(ignore: true)
  _$$MessageReplyImplCopyWith<_$MessageReplyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MessageReadReceipt _$MessageReadReceiptFromJson(Map<String, dynamic> json) {
  return _MessageReadReceipt.fromJson(json);
}

/// @nodoc
mixin _$MessageReadReceipt {
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'readAt')
  DateTime get readAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageReadReceiptCopyWith<MessageReadReceipt> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageReadReceiptCopyWith<$Res> {
  factory $MessageReadReceiptCopyWith(
          MessageReadReceipt value, $Res Function(MessageReadReceipt) then) =
      _$MessageReadReceiptCopyWithImpl<$Res, MessageReadReceipt>;
  @useResult
  $Res call({String userId, @JsonKey(name: 'readAt') DateTime readAt});
}

/// @nodoc
class _$MessageReadReceiptCopyWithImpl<$Res, $Val extends MessageReadReceipt>
    implements $MessageReadReceiptCopyWith<$Res> {
  _$MessageReadReceiptCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? readAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      readAt: null == readAt
          ? _value.readAt
          : readAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageReadReceiptImplCopyWith<$Res>
    implements $MessageReadReceiptCopyWith<$Res> {
  factory _$$MessageReadReceiptImplCopyWith(_$MessageReadReceiptImpl value,
          $Res Function(_$MessageReadReceiptImpl) then) =
      __$$MessageReadReceiptImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String userId, @JsonKey(name: 'readAt') DateTime readAt});
}

/// @nodoc
class __$$MessageReadReceiptImplCopyWithImpl<$Res>
    extends _$MessageReadReceiptCopyWithImpl<$Res, _$MessageReadReceiptImpl>
    implements _$$MessageReadReceiptImplCopyWith<$Res> {
  __$$MessageReadReceiptImplCopyWithImpl(_$MessageReadReceiptImpl _value,
      $Res Function(_$MessageReadReceiptImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? readAt = null,
  }) {
    return _then(_$MessageReadReceiptImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      readAt: null == readAt
          ? _value.readAt
          : readAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageReadReceiptImpl implements _MessageReadReceipt {
  const _$MessageReadReceiptImpl(
      {required this.userId, @JsonKey(name: 'readAt') required this.readAt});

  factory _$MessageReadReceiptImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageReadReceiptImplFromJson(json);

  @override
  final String userId;
  @override
  @JsonKey(name: 'readAt')
  final DateTime readAt;

  @override
  String toString() {
    return 'MessageReadReceipt(userId: $userId, readAt: $readAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageReadReceiptImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.readAt, readAt) || other.readAt == readAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, readAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageReadReceiptImplCopyWith<_$MessageReadReceiptImpl> get copyWith =>
      __$$MessageReadReceiptImplCopyWithImpl<_$MessageReadReceiptImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageReadReceiptImplToJson(
      this,
    );
  }
}

abstract class _MessageReadReceipt implements MessageReadReceipt {
  const factory _MessageReadReceipt(
          {required final String userId,
          @JsonKey(name: 'readAt') required final DateTime readAt}) =
      _$MessageReadReceiptImpl;

  factory _MessageReadReceipt.fromJson(Map<String, dynamic> json) =
      _$MessageReadReceiptImpl.fromJson;

  @override
  String get userId;
  @override
  @JsonKey(name: 'readAt')
  DateTime get readAt;
  @override
  @JsonKey(ignore: true)
  _$$MessageReadReceiptImplCopyWith<_$MessageReadReceiptImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MessageReaction _$MessageReactionFromJson(Map<String, dynamic> json) {
  return _MessageReaction.fromJson(json);
}

/// @nodoc
mixin _$MessageReaction {
  String get userId => throw _privateConstructorUsedError;
  String get emoji => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MessageReactionCopyWith<MessageReaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageReactionCopyWith<$Res> {
  factory $MessageReactionCopyWith(
          MessageReaction value, $Res Function(MessageReaction) then) =
      _$MessageReactionCopyWithImpl<$Res, MessageReaction>;
  @useResult
  $Res call(
      {String userId,
      String emoji,
      @JsonKey(name: 'createdAt') DateTime createdAt});
}

/// @nodoc
class _$MessageReactionCopyWithImpl<$Res, $Val extends MessageReaction>
    implements $MessageReactionCopyWith<$Res> {
  _$MessageReactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? emoji = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      emoji: null == emoji
          ? _value.emoji
          : emoji // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MessageReactionImplCopyWith<$Res>
    implements $MessageReactionCopyWith<$Res> {
  factory _$$MessageReactionImplCopyWith(_$MessageReactionImpl value,
          $Res Function(_$MessageReactionImpl) then) =
      __$$MessageReactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String emoji,
      @JsonKey(name: 'createdAt') DateTime createdAt});
}

/// @nodoc
class __$$MessageReactionImplCopyWithImpl<$Res>
    extends _$MessageReactionCopyWithImpl<$Res, _$MessageReactionImpl>
    implements _$$MessageReactionImplCopyWith<$Res> {
  __$$MessageReactionImplCopyWithImpl(
      _$MessageReactionImpl _value, $Res Function(_$MessageReactionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? emoji = null,
    Object? createdAt = null,
  }) {
    return _then(_$MessageReactionImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      emoji: null == emoji
          ? _value.emoji
          : emoji // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageReactionImpl implements _MessageReaction {
  const _$MessageReactionImpl(
      {required this.userId,
      required this.emoji,
      @JsonKey(name: 'createdAt') required this.createdAt});

  factory _$MessageReactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageReactionImplFromJson(json);

  @override
  final String userId;
  @override
  final String emoji;
  @override
  @JsonKey(name: 'createdAt')
  final DateTime createdAt;

  @override
  String toString() {
    return 'MessageReaction(userId: $userId, emoji: $emoji, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageReactionImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.emoji, emoji) || other.emoji == emoji) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, emoji, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageReactionImplCopyWith<_$MessageReactionImpl> get copyWith =>
      __$$MessageReactionImplCopyWithImpl<_$MessageReactionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageReactionImplToJson(
      this,
    );
  }
}

abstract class _MessageReaction implements MessageReaction {
  const factory _MessageReaction(
          {required final String userId,
          required final String emoji,
          @JsonKey(name: 'createdAt') required final DateTime createdAt}) =
      _$MessageReactionImpl;

  factory _MessageReaction.fromJson(Map<String, dynamic> json) =
      _$MessageReactionImpl.fromJson;

  @override
  String get userId;
  @override
  String get emoji;
  @override
  @JsonKey(name: 'createdAt')
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$MessageReactionImplCopyWith<_$MessageReactionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Chat _$ChatFromJson(Map<String, dynamic> json) {
  return _Chat.fromJson(json);
}

/// @nodoc
mixin _$Chat {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'isGroup')
  bool get isGroup => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastMessage')
  Message? get lastMessage => throw _privateConstructorUsedError;
  @JsonKey(name: 'unreadCount')
  int get unreadCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'isPinned')
  bool get isPinned => throw _privateConstructorUsedError;
  @JsonKey(name: 'isMuted')
  bool get isMuted => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'participants')
  List<ChatParticipant> get participants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatCopyWith<Chat> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatCopyWith<$Res> {
  factory $ChatCopyWith(Chat value, $Res Function(Chat) then) =
      _$ChatCopyWithImpl<$Res, Chat>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'isGroup') bool isGroup,
      String? name,
      String? avatarUrl,
      @JsonKey(name: 'lastMessage') Message? lastMessage,
      @JsonKey(name: 'unreadCount') int unreadCount,
      @JsonKey(name: 'isPinned') bool isPinned,
      @JsonKey(name: 'isMuted') bool isMuted,
      @JsonKey(name: 'updatedAt') DateTime updatedAt,
      @JsonKey(name: 'participants') List<ChatParticipant> participants});

  $MessageCopyWith<$Res>? get lastMessage;
}

/// @nodoc
class _$ChatCopyWithImpl<$Res, $Val extends Chat>
    implements $ChatCopyWith<$Res> {
  _$ChatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? isGroup = null,
    Object? name = freezed,
    Object? avatarUrl = freezed,
    Object? lastMessage = freezed,
    Object? unreadCount = null,
    Object? isPinned = null,
    Object? isMuted = null,
    Object? updatedAt = null,
    Object? participants = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      isGroup: null == isGroup
          ? _value.isGroup
          : isGroup // ignore: cast_nullable_to_non_nullable
              as bool,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessage: freezed == lastMessage
          ? _value.lastMessage
          : lastMessage // ignore: cast_nullable_to_non_nullable
              as Message?,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
      isPinned: null == isPinned
          ? _value.isPinned
          : isPinned // ignore: cast_nullable_to_non_nullable
              as bool,
      isMuted: null == isMuted
          ? _value.isMuted
          : isMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<ChatParticipant>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MessageCopyWith<$Res>? get lastMessage {
    if (_value.lastMessage == null) {
      return null;
    }

    return $MessageCopyWith<$Res>(_value.lastMessage!, (value) {
      return _then(_value.copyWith(lastMessage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChatImplCopyWith<$Res> implements $ChatCopyWith<$Res> {
  factory _$$ChatImplCopyWith(
          _$ChatImpl value, $Res Function(_$ChatImpl) then) =
      __$$ChatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'isGroup') bool isGroup,
      String? name,
      String? avatarUrl,
      @JsonKey(name: 'lastMessage') Message? lastMessage,
      @JsonKey(name: 'unreadCount') int unreadCount,
      @JsonKey(name: 'isPinned') bool isPinned,
      @JsonKey(name: 'isMuted') bool isMuted,
      @JsonKey(name: 'updatedAt') DateTime updatedAt,
      @JsonKey(name: 'participants') List<ChatParticipant> participants});

  @override
  $MessageCopyWith<$Res>? get lastMessage;
}

/// @nodoc
class __$$ChatImplCopyWithImpl<$Res>
    extends _$ChatCopyWithImpl<$Res, _$ChatImpl>
    implements _$$ChatImplCopyWith<$Res> {
  __$$ChatImplCopyWithImpl(_$ChatImpl _value, $Res Function(_$ChatImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? isGroup = null,
    Object? name = freezed,
    Object? avatarUrl = freezed,
    Object? lastMessage = freezed,
    Object? unreadCount = null,
    Object? isPinned = null,
    Object? isMuted = null,
    Object? updatedAt = null,
    Object? participants = null,
  }) {
    return _then(_$ChatImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      isGroup: null == isGroup
          ? _value.isGroup
          : isGroup // ignore: cast_nullable_to_non_nullable
              as bool,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessage: freezed == lastMessage
          ? _value.lastMessage
          : lastMessage // ignore: cast_nullable_to_non_nullable
              as Message?,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
      isPinned: null == isPinned
          ? _value.isPinned
          : isPinned // ignore: cast_nullable_to_non_nullable
              as bool,
      isMuted: null == isMuted
          ? _value.isMuted
          : isMuted // ignore: cast_nullable_to_non_nullable
              as bool,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<ChatParticipant>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatImpl implements _Chat {
  const _$ChatImpl(
      {required this.id,
      @JsonKey(name: 'isGroup') this.isGroup = false,
      this.name,
      this.avatarUrl,
      @JsonKey(name: 'lastMessage') this.lastMessage,
      @JsonKey(name: 'unreadCount') this.unreadCount = 0,
      @JsonKey(name: 'isPinned') this.isPinned = false,
      @JsonKey(name: 'isMuted') this.isMuted = false,
      @JsonKey(name: 'updatedAt') required this.updatedAt,
      @JsonKey(name: 'participants')
      final List<ChatParticipant> participants = const []})
      : _participants = participants;

  factory _$ChatImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'isGroup')
  final bool isGroup;
  @override
  final String? name;
  @override
  final String? avatarUrl;
  @override
  @JsonKey(name: 'lastMessage')
  final Message? lastMessage;
  @override
  @JsonKey(name: 'unreadCount')
  final int unreadCount;
  @override
  @JsonKey(name: 'isPinned')
  final bool isPinned;
  @override
  @JsonKey(name: 'isMuted')
  final bool isMuted;
  @override
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;
  final List<ChatParticipant> _participants;
  @override
  @JsonKey(name: 'participants')
  List<ChatParticipant> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

  @override
  String toString() {
    return 'Chat(id: $id, isGroup: $isGroup, name: $name, avatarUrl: $avatarUrl, lastMessage: $lastMessage, unreadCount: $unreadCount, isPinned: $isPinned, isMuted: $isMuted, updatedAt: $updatedAt, participants: $participants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.isGroup, isGroup) || other.isGroup == isGroup) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.lastMessage, lastMessage) ||
                other.lastMessage == lastMessage) &&
            (identical(other.unreadCount, unreadCount) ||
                other.unreadCount == unreadCount) &&
            (identical(other.isPinned, isPinned) ||
                other.isPinned == isPinned) &&
            (identical(other.isMuted, isMuted) || other.isMuted == isMuted) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      isGroup,
      name,
      avatarUrl,
      lastMessage,
      unreadCount,
      isPinned,
      isMuted,
      updatedAt,
      const DeepCollectionEquality().hash(_participants));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatImplCopyWith<_$ChatImpl> get copyWith =>
      __$$ChatImplCopyWithImpl<_$ChatImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatImplToJson(
      this,
    );
  }
}

abstract class _Chat implements Chat {
  const factory _Chat(
      {required final String id,
      @JsonKey(name: 'isGroup') final bool isGroup,
      final String? name,
      final String? avatarUrl,
      @JsonKey(name: 'lastMessage') final Message? lastMessage,
      @JsonKey(name: 'unreadCount') final int unreadCount,
      @JsonKey(name: 'isPinned') final bool isPinned,
      @JsonKey(name: 'isMuted') final bool isMuted,
      @JsonKey(name: 'updatedAt') required final DateTime updatedAt,
      @JsonKey(name: 'participants')
      final List<ChatParticipant> participants}) = _$ChatImpl;

  factory _Chat.fromJson(Map<String, dynamic> json) = _$ChatImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'isGroup')
  bool get isGroup;
  @override
  String? get name;
  @override
  String? get avatarUrl;
  @override
  @JsonKey(name: 'lastMessage')
  Message? get lastMessage;
  @override
  @JsonKey(name: 'unreadCount')
  int get unreadCount;
  @override
  @JsonKey(name: 'isPinned')
  bool get isPinned;
  @override
  @JsonKey(name: 'isMuted')
  bool get isMuted;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt;
  @override
  @JsonKey(name: 'participants')
  List<ChatParticipant> get participants;
  @override
  @JsonKey(ignore: true)
  _$$ChatImplCopyWith<_$ChatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChatParticipant _$ChatParticipantFromJson(Map<String, dynamic> json) {
  return _ChatParticipant.fromJson(json);
}

/// @nodoc
mixin _$ChatParticipant {
  String get userId => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'isOnline')
  bool get isOnline => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastSeen')
  DateTime? get lastSeen => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatParticipantCopyWith<ChatParticipant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatParticipantCopyWith<$Res> {
  factory $ChatParticipantCopyWith(
          ChatParticipant value, $Res Function(ChatParticipant) then) =
      _$ChatParticipantCopyWithImpl<$Res, ChatParticipant>;
  @useResult
  $Res call(
      {String userId,
      String displayName,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline,
      @JsonKey(name: 'lastSeen') DateTime? lastSeen});
}

/// @nodoc
class _$ChatParticipantCopyWithImpl<$Res, $Val extends ChatParticipant>
    implements $ChatParticipantCopyWith<$Res> {
  _$ChatParticipantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
    Object? lastSeen = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: null == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
      lastSeen: freezed == lastSeen
          ? _value.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatParticipantImplCopyWith<$Res>
    implements $ChatParticipantCopyWith<$Res> {
  factory _$$ChatParticipantImplCopyWith(_$ChatParticipantImpl value,
          $Res Function(_$ChatParticipantImpl) then) =
      __$$ChatParticipantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String userId,
      String displayName,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline,
      @JsonKey(name: 'lastSeen') DateTime? lastSeen});
}

/// @nodoc
class __$$ChatParticipantImplCopyWithImpl<$Res>
    extends _$ChatParticipantCopyWithImpl<$Res, _$ChatParticipantImpl>
    implements _$$ChatParticipantImplCopyWith<$Res> {
  __$$ChatParticipantImplCopyWithImpl(
      _$ChatParticipantImpl _value, $Res Function(_$ChatParticipantImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? displayName = null,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
    Object? lastSeen = freezed,
  }) {
    return _then(_$ChatParticipantImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isOnline: null == isOnline
          ? _value.isOnline
          : isOnline // ignore: cast_nullable_to_non_nullable
              as bool,
      lastSeen: freezed == lastSeen
          ? _value.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatParticipantImpl implements _ChatParticipant {
  const _$ChatParticipantImpl(
      {required this.userId,
      required this.displayName,
      this.avatarUrl,
      @JsonKey(name: 'isOnline') this.isOnline = false,
      @JsonKey(name: 'lastSeen') this.lastSeen});

  factory _$ChatParticipantImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatParticipantImplFromJson(json);

  @override
  final String userId;
  @override
  final String displayName;
  @override
  final String? avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  final bool isOnline;
  @override
  @JsonKey(name: 'lastSeen')
  final DateTime? lastSeen;

  @override
  String toString() {
    return 'ChatParticipant(userId: $userId, displayName: $displayName, avatarUrl: $avatarUrl, isOnline: $isOnline, lastSeen: $lastSeen)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatParticipantImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, userId, displayName, avatarUrl, isOnline, lastSeen);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatParticipantImplCopyWith<_$ChatParticipantImpl> get copyWith =>
      __$$ChatParticipantImplCopyWithImpl<_$ChatParticipantImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatParticipantImplToJson(
      this,
    );
  }
}

abstract class _ChatParticipant implements ChatParticipant {
  const factory _ChatParticipant(
          {required final String userId,
          required final String displayName,
          final String? avatarUrl,
          @JsonKey(name: 'isOnline') final bool isOnline,
          @JsonKey(name: 'lastSeen') final DateTime? lastSeen}) =
      _$ChatParticipantImpl;

  factory _ChatParticipant.fromJson(Map<String, dynamic> json) =
      _$ChatParticipantImpl.fromJson;

  @override
  String get userId;
  @override
  String get displayName;
  @override
  String? get avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  bool get isOnline;
  @override
  @JsonKey(name: 'lastSeen')
  DateTime? get lastSeen;
  @override
  @JsonKey(ignore: true)
  _$$ChatParticipantImplCopyWith<_$ChatParticipantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
