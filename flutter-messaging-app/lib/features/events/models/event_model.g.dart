// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventImpl _$$EventImplFromJson(Map<String, dynamic> json) => _$EventImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      location: json['location'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      maxAttendees: (json['maxAttendees'] as num?)?.toInt(),
      isPublic: json['isPublic'] as bool? ?? false,
      createdBy: json['createdBy'] as String,
      settings: json['settings'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      attendeeCount: (json['attendeeCount'] as num?)?.toInt() ?? 0,
      creator: json['creator'] == null
          ? null
          : EventCreator.fromJson(json['creator'] as Map<String, dynamic>),
      participants: (json['participants'] as List<dynamic>?)
              ?.map((e) => EventParticipant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$EventImplToJson(_$EventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'maxAttendees': instance.maxAttendees,
      'isPublic': instance.isPublic,
      'createdBy': instance.createdBy,
      'settings': instance.settings,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'attendeeCount': instance.attendeeCount,
      'creator': instance.creator,
      'participants': instance.participants,
    };

_$EventCreatorImpl _$$EventCreatorImplFromJson(Map<String, dynamic> json) =>
    _$EventCreatorImpl(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      username: json['username'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      isOnline: json['isOnline'] as bool? ?? false,
    );

Map<String, dynamic> _$$EventCreatorImplToJson(_$EventCreatorImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'username': instance.username,
      'avatarUrl': instance.avatarUrl,
      'isOnline': instance.isOnline,
    };

_$EventParticipantImpl _$$EventParticipantImplFromJson(
        Map<String, dynamic> json) =>
    _$EventParticipantImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      eventId: json['eventId'] as String,
      status: $enumDecodeNullable(
              _$EventParticipantStatusEnumMap, json['participantStatus']) ??
          EventParticipantStatus.interested,
      joinedAt: DateTime.parse(json['joinedAt'] as String),
      user: json['user'] == null
          ? null
          : EventUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$EventParticipantImplToJson(
        _$EventParticipantImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'eventId': instance.eventId,
      'participantStatus': _$EventParticipantStatusEnumMap[instance.status]!,
      'joinedAt': instance.joinedAt.toIso8601String(),
      'user': instance.user,
    };

const _$EventParticipantStatusEnumMap = {
  EventParticipantStatus.going: 'GOING',
  EventParticipantStatus.maybe: 'MAYBE',
  EventParticipantStatus.interested: 'INTERESTED',
  EventParticipantStatus.notGoing: 'NOT_GOING',
};

_$EventUserImpl _$$EventUserImplFromJson(Map<String, dynamic> json) =>
    _$EventUserImpl(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      username: json['username'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      isOnline: json['isOnline'] as bool? ?? false,
    );

Map<String, dynamic> _$$EventUserImplToJson(_$EventUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'username': instance.username,
      'avatarUrl': instance.avatarUrl,
      'isOnline': instance.isOnline,
    };
