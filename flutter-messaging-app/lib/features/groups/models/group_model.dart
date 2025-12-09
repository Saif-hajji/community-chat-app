import 'package:freezed_annotation/freezed_annotation.dart';

part 'group_model.freezed.dart';
part 'group_model.g.dart';

@freezed
class Group with _$Group {
  const factory Group({
    required String id,
    required String name,
    String? description,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isPublic') bool isPublic,
    @Default(200) @JsonKey(name: 'maxMembers') int maxMembers,
    double? latitude,
    double? longitude,
    double? radius, // Geographic radius for joining
    @JsonKey(name: 'createdBy') required String createdBy,
    Map<String, dynamic>? settings,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    @Default(0) @JsonKey(name: 'memberCount') int memberCount,
    @Default(false) @JsonKey(name: 'isMember') bool isMember,
    @Default([]) @JsonKey(name: 'members') List<GroupMember> members,
  }) = _Group;

  factory Group.fromJson(Map<String, dynamic> json) => _$GroupFromJson(json);
}

@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String userId,
    required String displayName,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isOnline') bool isOnline,
    @JsonKey(name: 'lastSeen') DateTime? lastSeen,
    @JsonKey(name: 'joinedAt') required DateTime joinedAt,
    @Default(GroupRole.member) @JsonKey(name: 'role') GroupRole role,
  }) = _GroupMember;

  factory GroupMember.fromJson(Map<String, dynamic> json) =>
      _$GroupMemberFromJson(json);
}

enum GroupRole {
  @JsonValue('ADMIN')
  admin,
  @JsonValue('MODERATOR')
  moderator,
  @JsonValue('MEMBER')
  member,
}
