// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Event _$EventFromJson(Map<String, dynamic> json) {
  return _Event.fromJson(json);
}

/// @nodoc
mixin _$Event {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  DateTime get endTime => throw _privateConstructorUsedError;
  int? get maxAttendees => throw _privateConstructorUsedError;
  @JsonKey(name: 'isPublic')
  bool get isPublic => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdBy')
  String get createdBy => throw _privateConstructorUsedError;
  Map<String, dynamic>? get settings => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'attendeeCount')
  int get attendeeCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'creator')
  EventCreator? get creator => throw _privateConstructorUsedError;
  @JsonKey(name: 'participants')
  List<EventParticipant> get participants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventCopyWith<Event> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) then) =
      _$EventCopyWithImpl<$Res, Event>;
  @useResult
  $Res call(
      {String id,
      String title,
      String? description,
      String location,
      double latitude,
      double longitude,
      DateTime startTime,
      DateTime endTime,
      int? maxAttendees,
      @JsonKey(name: 'isPublic') bool isPublic,
      @JsonKey(name: 'createdBy') String createdBy,
      Map<String, dynamic>? settings,
      @JsonKey(name: 'createdAt') DateTime createdAt,
      @JsonKey(name: 'updatedAt') DateTime updatedAt,
      @JsonKey(name: 'attendeeCount') int attendeeCount,
      @JsonKey(name: 'creator') EventCreator? creator,
      @JsonKey(name: 'participants') List<EventParticipant> participants});

  $EventCreatorCopyWith<$Res>? get creator;
}

/// @nodoc
class _$EventCopyWithImpl<$Res, $Val extends Event>
    implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? location = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? maxAttendees = freezed,
    Object? isPublic = null,
    Object? createdBy = null,
    Object? settings = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? attendeeCount = null,
    Object? creator = freezed,
    Object? participants = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maxAttendees: freezed == maxAttendees
          ? _value.maxAttendees
          : maxAttendees // ignore: cast_nullable_to_non_nullable
              as int?,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      settings: freezed == settings
          ? _value.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      attendeeCount: null == attendeeCount
          ? _value.attendeeCount
          : attendeeCount // ignore: cast_nullable_to_non_nullable
              as int,
      creator: freezed == creator
          ? _value.creator
          : creator // ignore: cast_nullable_to_non_nullable
              as EventCreator?,
      participants: null == participants
          ? _value.participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<EventParticipant>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EventCreatorCopyWith<$Res>? get creator {
    if (_value.creator == null) {
      return null;
    }

    return $EventCreatorCopyWith<$Res>(_value.creator!, (value) {
      return _then(_value.copyWith(creator: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventImplCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$$EventImplCopyWith(
          _$EventImpl value, $Res Function(_$EventImpl) then) =
      __$$EventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String? description,
      String location,
      double latitude,
      double longitude,
      DateTime startTime,
      DateTime endTime,
      int? maxAttendees,
      @JsonKey(name: 'isPublic') bool isPublic,
      @JsonKey(name: 'createdBy') String createdBy,
      Map<String, dynamic>? settings,
      @JsonKey(name: 'createdAt') DateTime createdAt,
      @JsonKey(name: 'updatedAt') DateTime updatedAt,
      @JsonKey(name: 'attendeeCount') int attendeeCount,
      @JsonKey(name: 'creator') EventCreator? creator,
      @JsonKey(name: 'participants') List<EventParticipant> participants});

  @override
  $EventCreatorCopyWith<$Res>? get creator;
}

/// @nodoc
class __$$EventImplCopyWithImpl<$Res>
    extends _$EventCopyWithImpl<$Res, _$EventImpl>
    implements _$$EventImplCopyWith<$Res> {
  __$$EventImplCopyWithImpl(
      _$EventImpl _value, $Res Function(_$EventImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? location = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? maxAttendees = freezed,
    Object? isPublic = null,
    Object? createdBy = null,
    Object? settings = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? attendeeCount = null,
    Object? creator = freezed,
    Object? participants = null,
  }) {
    return _then(_$EventImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      maxAttendees: freezed == maxAttendees
          ? _value.maxAttendees
          : maxAttendees // ignore: cast_nullable_to_non_nullable
              as int?,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      settings: freezed == settings
          ? _value._settings
          : settings // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      attendeeCount: null == attendeeCount
          ? _value.attendeeCount
          : attendeeCount // ignore: cast_nullable_to_non_nullable
              as int,
      creator: freezed == creator
          ? _value.creator
          : creator // ignore: cast_nullable_to_non_nullable
              as EventCreator?,
      participants: null == participants
          ? _value._participants
          : participants // ignore: cast_nullable_to_non_nullable
              as List<EventParticipant>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventImpl implements _Event {
  const _$EventImpl(
      {required this.id,
      required this.title,
      this.description,
      required this.location,
      required this.latitude,
      required this.longitude,
      required this.startTime,
      required this.endTime,
      this.maxAttendees,
      @JsonKey(name: 'isPublic') this.isPublic = false,
      @JsonKey(name: 'createdBy') required this.createdBy,
      final Map<String, dynamic>? settings,
      @JsonKey(name: 'createdAt') required this.createdAt,
      @JsonKey(name: 'updatedAt') required this.updatedAt,
      @JsonKey(name: 'attendeeCount') this.attendeeCount = 0,
      @JsonKey(name: 'creator') this.creator,
      @JsonKey(name: 'participants')
      final List<EventParticipant> participants = const []})
      : _settings = settings,
        _participants = participants;

  factory _$EventImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String location;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final DateTime startTime;
  @override
  final DateTime endTime;
  @override
  final int? maxAttendees;
  @override
  @JsonKey(name: 'isPublic')
  final bool isPublic;
  @override
  @JsonKey(name: 'createdBy')
  final String createdBy;
  final Map<String, dynamic>? _settings;
  @override
  Map<String, dynamic>? get settings {
    final value = _settings;
    if (value == null) return null;
    if (_settings is EqualUnmodifiableMapView) return _settings;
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
  @JsonKey(name: 'attendeeCount')
  final int attendeeCount;
  @override
  @JsonKey(name: 'creator')
  final EventCreator? creator;
  final List<EventParticipant> _participants;
  @override
  @JsonKey(name: 'participants')
  List<EventParticipant> get participants {
    if (_participants is EqualUnmodifiableListView) return _participants;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_participants);
  }

  @override
  String toString() {
    return 'Event(id: $id, title: $title, description: $description, location: $location, latitude: $latitude, longitude: $longitude, startTime: $startTime, endTime: $endTime, maxAttendees: $maxAttendees, isPublic: $isPublic, createdBy: $createdBy, settings: $settings, createdAt: $createdAt, updatedAt: $updatedAt, attendeeCount: $attendeeCount, creator: $creator, participants: $participants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.maxAttendees, maxAttendees) ||
                other.maxAttendees == maxAttendees) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(other._settings, _settings) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.attendeeCount, attendeeCount) ||
                other.attendeeCount == attendeeCount) &&
            (identical(other.creator, creator) || other.creator == creator) &&
            const DeepCollectionEquality()
                .equals(other._participants, _participants));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      location,
      latitude,
      longitude,
      startTime,
      endTime,
      maxAttendees,
      isPublic,
      createdBy,
      const DeepCollectionEquality().hash(_settings),
      createdAt,
      updatedAt,
      attendeeCount,
      creator,
      const DeepCollectionEquality().hash(_participants));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      __$$EventImplCopyWithImpl<_$EventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventImplToJson(
      this,
    );
  }
}

abstract class _Event implements Event {
  const factory _Event(
      {required final String id,
      required final String title,
      final String? description,
      required final String location,
      required final double latitude,
      required final double longitude,
      required final DateTime startTime,
      required final DateTime endTime,
      final int? maxAttendees,
      @JsonKey(name: 'isPublic') final bool isPublic,
      @JsonKey(name: 'createdBy') required final String createdBy,
      final Map<String, dynamic>? settings,
      @JsonKey(name: 'createdAt') required final DateTime createdAt,
      @JsonKey(name: 'updatedAt') required final DateTime updatedAt,
      @JsonKey(name: 'attendeeCount') final int attendeeCount,
      @JsonKey(name: 'creator') final EventCreator? creator,
      @JsonKey(name: 'participants')
      final List<EventParticipant> participants}) = _$EventImpl;

  factory _Event.fromJson(Map<String, dynamic> json) = _$EventImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String? get description;
  @override
  String get location;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  DateTime get startTime;
  @override
  DateTime get endTime;
  @override
  int? get maxAttendees;
  @override
  @JsonKey(name: 'isPublic')
  bool get isPublic;
  @override
  @JsonKey(name: 'createdBy')
  String get createdBy;
  @override
  Map<String, dynamic>? get settings;
  @override
  @JsonKey(name: 'createdAt')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt;
  @override
  @JsonKey(name: 'attendeeCount')
  int get attendeeCount;
  @override
  @JsonKey(name: 'creator')
  EventCreator? get creator;
  @override
  @JsonKey(name: 'participants')
  List<EventParticipant> get participants;
  @override
  @JsonKey(ignore: true)
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EventCreator _$EventCreatorFromJson(Map<String, dynamic> json) {
  return _EventCreator.fromJson(json);
}

/// @nodoc
mixin _$EventCreator {
  String get id => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'isOnline')
  bool get isOnline => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventCreatorCopyWith<EventCreator> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCreatorCopyWith<$Res> {
  factory $EventCreatorCopyWith(
          EventCreator value, $Res Function(EventCreator) then) =
      _$EventCreatorCopyWithImpl<$Res, EventCreator>;
  @useResult
  $Res call(
      {String id,
      String displayName,
      String? username,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline});
}

/// @nodoc
class _$EventCreatorCopyWithImpl<$Res, $Val extends EventCreator>
    implements $EventCreatorCopyWith<$Res> {
  _$EventCreatorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? username = freezed,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$EventCreatorImplCopyWith<$Res>
    implements $EventCreatorCopyWith<$Res> {
  factory _$$EventCreatorImplCopyWith(
          _$EventCreatorImpl value, $Res Function(_$EventCreatorImpl) then) =
      __$$EventCreatorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String displayName,
      String? username,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline});
}

/// @nodoc
class __$$EventCreatorImplCopyWithImpl<$Res>
    extends _$EventCreatorCopyWithImpl<$Res, _$EventCreatorImpl>
    implements _$$EventCreatorImplCopyWith<$Res> {
  __$$EventCreatorImplCopyWithImpl(
      _$EventCreatorImpl _value, $Res Function(_$EventCreatorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? username = freezed,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
  }) {
    return _then(_$EventCreatorImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$EventCreatorImpl implements _EventCreator {
  const _$EventCreatorImpl(
      {required this.id,
      required this.displayName,
      this.username,
      this.avatarUrl,
      @JsonKey(name: 'isOnline') this.isOnline = false});

  factory _$EventCreatorImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventCreatorImplFromJson(json);

  @override
  final String id;
  @override
  final String displayName;
  @override
  final String? username;
  @override
  final String? avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  final bool isOnline;

  @override
  String toString() {
    return 'EventCreator(id: $id, displayName: $displayName, username: $username, avatarUrl: $avatarUrl, isOnline: $isOnline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventCreatorImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, displayName, username, avatarUrl, isOnline);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventCreatorImplCopyWith<_$EventCreatorImpl> get copyWith =>
      __$$EventCreatorImplCopyWithImpl<_$EventCreatorImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventCreatorImplToJson(
      this,
    );
  }
}

abstract class _EventCreator implements EventCreator {
  const factory _EventCreator(
      {required final String id,
      required final String displayName,
      final String? username,
      final String? avatarUrl,
      @JsonKey(name: 'isOnline') final bool isOnline}) = _$EventCreatorImpl;

  factory _EventCreator.fromJson(Map<String, dynamic> json) =
      _$EventCreatorImpl.fromJson;

  @override
  String get id;
  @override
  String get displayName;
  @override
  String? get username;
  @override
  String? get avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  bool get isOnline;
  @override
  @JsonKey(ignore: true)
  _$$EventCreatorImplCopyWith<_$EventCreatorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EventParticipant _$EventParticipantFromJson(Map<String, dynamic> json) {
  return _EventParticipant.fromJson(json);
}

/// @nodoc
mixin _$EventParticipant {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get eventId => throw _privateConstructorUsedError;
  @JsonKey(name: 'participantStatus')
  EventParticipantStatus get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'joinedAt')
  DateTime get joinedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'user')
  EventUser? get user => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventParticipantCopyWith<EventParticipant> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventParticipantCopyWith<$Res> {
  factory $EventParticipantCopyWith(
          EventParticipant value, $Res Function(EventParticipant) then) =
      _$EventParticipantCopyWithImpl<$Res, EventParticipant>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String eventId,
      @JsonKey(name: 'participantStatus') EventParticipantStatus status,
      @JsonKey(name: 'joinedAt') DateTime joinedAt,
      @JsonKey(name: 'user') EventUser? user});

  $EventUserCopyWith<$Res>? get user;
}

/// @nodoc
class _$EventParticipantCopyWithImpl<$Res, $Val extends EventParticipant>
    implements $EventParticipantCopyWith<$Res> {
  _$EventParticipantCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? eventId = null,
    Object? status = null,
    Object? joinedAt = null,
    Object? user = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as EventParticipantStatus,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as EventUser?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EventUserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $EventUserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventParticipantImplCopyWith<$Res>
    implements $EventParticipantCopyWith<$Res> {
  factory _$$EventParticipantImplCopyWith(_$EventParticipantImpl value,
          $Res Function(_$EventParticipantImpl) then) =
      __$$EventParticipantImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String eventId,
      @JsonKey(name: 'participantStatus') EventParticipantStatus status,
      @JsonKey(name: 'joinedAt') DateTime joinedAt,
      @JsonKey(name: 'user') EventUser? user});

  @override
  $EventUserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$EventParticipantImplCopyWithImpl<$Res>
    extends _$EventParticipantCopyWithImpl<$Res, _$EventParticipantImpl>
    implements _$$EventParticipantImplCopyWith<$Res> {
  __$$EventParticipantImplCopyWithImpl(_$EventParticipantImpl _value,
      $Res Function(_$EventParticipantImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? eventId = null,
    Object? status = null,
    Object? joinedAt = null,
    Object? user = freezed,
  }) {
    return _then(_$EventParticipantImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as EventParticipantStatus,
      joinedAt: null == joinedAt
          ? _value.joinedAt
          : joinedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as EventUser?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventParticipantImpl implements _EventParticipant {
  const _$EventParticipantImpl(
      {required this.id,
      required this.userId,
      required this.eventId,
      @JsonKey(name: 'participantStatus')
      this.status = EventParticipantStatus.interested,
      @JsonKey(name: 'joinedAt') required this.joinedAt,
      @JsonKey(name: 'user') this.user});

  factory _$EventParticipantImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventParticipantImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String eventId;
  @override
  @JsonKey(name: 'participantStatus')
  final EventParticipantStatus status;
  @override
  @JsonKey(name: 'joinedAt')
  final DateTime joinedAt;
  @override
  @JsonKey(name: 'user')
  final EventUser? user;

  @override
  String toString() {
    return 'EventParticipant(id: $id, userId: $userId, eventId: $eventId, status: $status, joinedAt: $joinedAt, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventParticipantImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.joinedAt, joinedAt) ||
                other.joinedAt == joinedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userId, eventId, status, joinedAt, user);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventParticipantImplCopyWith<_$EventParticipantImpl> get copyWith =>
      __$$EventParticipantImplCopyWithImpl<_$EventParticipantImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventParticipantImplToJson(
      this,
    );
  }
}

abstract class _EventParticipant implements EventParticipant {
  const factory _EventParticipant(
      {required final String id,
      required final String userId,
      required final String eventId,
      @JsonKey(name: 'participantStatus') final EventParticipantStatus status,
      @JsonKey(name: 'joinedAt') required final DateTime joinedAt,
      @JsonKey(name: 'user') final EventUser? user}) = _$EventParticipantImpl;

  factory _EventParticipant.fromJson(Map<String, dynamic> json) =
      _$EventParticipantImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get eventId;
  @override
  @JsonKey(name: 'participantStatus')
  EventParticipantStatus get status;
  @override
  @JsonKey(name: 'joinedAt')
  DateTime get joinedAt;
  @override
  @JsonKey(name: 'user')
  EventUser? get user;
  @override
  @JsonKey(ignore: true)
  _$$EventParticipantImplCopyWith<_$EventParticipantImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EventUser _$EventUserFromJson(Map<String, dynamic> json) {
  return _EventUser.fromJson(json);
}

/// @nodoc
mixin _$EventUser {
  String get id => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'isOnline')
  bool get isOnline => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EventUserCopyWith<EventUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventUserCopyWith<$Res> {
  factory $EventUserCopyWith(EventUser value, $Res Function(EventUser) then) =
      _$EventUserCopyWithImpl<$Res, EventUser>;
  @useResult
  $Res call(
      {String id,
      String displayName,
      String? username,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline});
}

/// @nodoc
class _$EventUserCopyWithImpl<$Res, $Val extends EventUser>
    implements $EventUserCopyWith<$Res> {
  _$EventUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? username = freezed,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$EventUserImplCopyWith<$Res>
    implements $EventUserCopyWith<$Res> {
  factory _$$EventUserImplCopyWith(
          _$EventUserImpl value, $Res Function(_$EventUserImpl) then) =
      __$$EventUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String displayName,
      String? username,
      String? avatarUrl,
      @JsonKey(name: 'isOnline') bool isOnline});
}

/// @nodoc
class __$$EventUserImplCopyWithImpl<$Res>
    extends _$EventUserCopyWithImpl<$Res, _$EventUserImpl>
    implements _$$EventUserImplCopyWith<$Res> {
  __$$EventUserImplCopyWithImpl(
      _$EventUserImpl _value, $Res Function(_$EventUserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = null,
    Object? username = freezed,
    Object? avatarUrl = freezed,
    Object? isOnline = null,
  }) {
    return _then(_$EventUserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$EventUserImpl implements _EventUser {
  const _$EventUserImpl(
      {required this.id,
      required this.displayName,
      this.username,
      this.avatarUrl,
      @JsonKey(name: 'isOnline') this.isOnline = false});

  factory _$EventUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventUserImplFromJson(json);

  @override
  final String id;
  @override
  final String displayName;
  @override
  final String? username;
  @override
  final String? avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  final bool isOnline;

  @override
  String toString() {
    return 'EventUser(id: $id, displayName: $displayName, username: $username, avatarUrl: $avatarUrl, isOnline: $isOnline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.isOnline, isOnline) ||
                other.isOnline == isOnline));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, displayName, username, avatarUrl, isOnline);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EventUserImplCopyWith<_$EventUserImpl> get copyWith =>
      __$$EventUserImplCopyWithImpl<_$EventUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventUserImplToJson(
      this,
    );
  }
}

abstract class _EventUser implements EventUser {
  const factory _EventUser(
      {required final String id,
      required final String displayName,
      final String? username,
      final String? avatarUrl,
      @JsonKey(name: 'isOnline') final bool isOnline}) = _$EventUserImpl;

  factory _EventUser.fromJson(Map<String, dynamic> json) =
      _$EventUserImpl.fromJson;

  @override
  String get id;
  @override
  String get displayName;
  @override
  String? get username;
  @override
  String? get avatarUrl;
  @override
  @JsonKey(name: 'isOnline')
  bool get isOnline;
  @override
  @JsonKey(ignore: true)
  _$$EventUserImplCopyWith<_$EventUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
