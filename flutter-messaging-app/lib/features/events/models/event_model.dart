import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
class Event with _$Event {
  const factory Event({
    required String id,
    required String title,
    String? description,
    required String location,
    required double latitude,
    required double longitude,
    required DateTime startTime,
    required DateTime endTime,
    int? maxAttendees,
    @Default(false) @JsonKey(name: 'isPublic') bool isPublic,
    @JsonKey(name: 'createdBy') required String createdBy,
    Map<String, dynamic>? settings,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    @Default(0) @JsonKey(name: 'attendeeCount') int attendeeCount,
    @JsonKey(name: 'creator') EventCreator? creator,
    @Default([])
    @JsonKey(name: 'participants')
    List<EventParticipant> participants,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}

@freezed
class EventCreator with _$EventCreator {
  const factory EventCreator({
    required String id,
    required String displayName,
    String? username,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isOnline') bool isOnline,
  }) = _EventCreator;

  factory EventCreator.fromJson(Map<String, dynamic> json) =>
      _$EventCreatorFromJson(json);
}

@freezed
class EventParticipant with _$EventParticipant {
  const factory EventParticipant({
    required String id,
    required String userId,
    required String eventId,
    @Default(EventParticipantStatus.interested)
    @JsonKey(name: 'participantStatus')
    EventParticipantStatus status,
    @JsonKey(name: 'joinedAt') required DateTime joinedAt,
    @JsonKey(name: 'user') EventUser? user,
  }) = _EventParticipant;

  factory EventParticipant.fromJson(Map<String, dynamic> json) =>
      _$EventParticipantFromJson(json);
}

@freezed
class EventUser with _$EventUser {
  const factory EventUser({
    required String id,
    required String displayName,
    String? username,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isOnline') bool isOnline,
  }) = _EventUser;

  factory EventUser.fromJson(Map<String, dynamic> json) =>
      _$EventUserFromJson(json);
}

enum EventParticipantStatus {
  @JsonValue('GOING')
  going,
  @JsonValue('MAYBE')
  maybe,
  @JsonValue('INTERESTED')
  interested,
  @JsonValue('NOT_GOING')
  notGoing,
}
