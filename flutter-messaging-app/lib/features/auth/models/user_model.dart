import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String phoneNumber,
    required String username,
    required String displayName,
    String? bio,
    String? avatarUrl,
    String? publicKey,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'last_seen') DateTime? lastSeen,
    @Default(false) @JsonKey(name: 'is_online') bool isOnline,
    @JsonKey(name: 'location') UserLocation? location,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class UserLocation with _$UserLocation {
  const factory UserLocation({
    required double latitude,
    required double longitude,
    @JsonKey(name: 'address') String? address,
  }) = _UserLocation;

  factory UserLocation.fromJson(Map<String, dynamic> json) =>
      _$UserLocationFromJson(json);
}

@freezed
class SafetyNumber with _$SafetyNumber {
  const factory SafetyNumber({
    required String userId,
    required String number,
    @Default(false) @JsonKey(name: 'is_verified') bool isVerified,
  }) = _SafetyNumber;

  factory SafetyNumber.fromJson(Map<String, dynamic> json) =>
      _$SafetyNumberFromJson(json);
}
