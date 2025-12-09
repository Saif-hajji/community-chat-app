import 'package:freezed_annotation/freezed_annotation.dart';

part 'newsfeed_model.freezed.dart';
part 'newsfeed_model.g.dart';

@freezed
class Post with _$Post {
  const factory Post({
    required String id,
    required String userId,
    required String content,
    @Default(PostType.text) @JsonKey(name: 'postType') PostType postType,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    @JsonKey(name: 'locationData') LocationData? locationData,
    @Default(0) @JsonKey(name: 'likesCount') int likesCount,
    @Default(0) @JsonKey(name: 'commentsCount') int commentsCount,
    @Default(0) @JsonKey(name: 'sharesCount') int sharesCount,
    @Default(false) @JsonKey(name: 'isLiked') bool isLiked,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    @JsonKey(name: 'user') PostUser? user,
    @Default([]) @JsonKey(name: 'likes') List<Like> likes,
    @Default([]) @JsonKey(name: 'comments') List<Comment> comments,
  }) = _Post;

  factory Post.fromJson(Map<String, dynamic> json) => _$PostFromJson(json);
}

@freezed
class PostUser with _$PostUser {
  const factory PostUser({
    required String id,
    required String displayName,
    String? username,
    String? avatarUrl,
    @Default(false) @JsonKey(name: 'isOnline') bool isOnline,
  }) = _PostUser;

  factory PostUser.fromJson(Map<String, dynamic> json) =>
      _$PostUserFromJson(json);
}

@freezed
class Like with _$Like {
  const factory Like({
    required String id,
    required String userId,
    required String postId,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'user') PostUser? user,
  }) = _Like;

  factory Like.fromJson(Map<String, dynamic> json) => _$LikeFromJson(json);
}

@freezed
class Comment with _$Comment {
  const factory Comment({
    required String id,
    required String userId,
    required String postId,
    required String content,
    @JsonKey(name: 'parentId') String? parentId,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
    @JsonKey(name: 'user') PostUser? user,
    @Default([]) @JsonKey(name: 'replies') List<Comment> replies,
  }) = _Comment;

  factory Comment.fromJson(Map<String, dynamic> json) =>
      _$CommentFromJson(json);
}

@freezed
class LocationData with _$LocationData {
  const factory LocationData({
    required double latitude,
    required double longitude,
    String? address,
    String? placeName,
  }) = _LocationData;

  factory LocationData.fromJson(Map<String, dynamic> json) =>
      _$LocationDataFromJson(json);
}

enum PostType {
  @JsonValue('TEXT')
  text,
  @JsonValue('IMAGE')
  image,
  @JsonValue('VIDEO')
  video,
  @JsonValue('LOCATION')
  location,
  @JsonValue('EVENT')
  event,
  @JsonValue('POLL')
  poll,
}
