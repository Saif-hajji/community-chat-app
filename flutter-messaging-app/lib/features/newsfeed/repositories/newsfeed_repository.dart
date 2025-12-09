import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/secure_storage.dart';
import '../models/newsfeed_model.dart';

class NewsfeedRepository {
  final Dio _dio;

  NewsfeedRepository()
      : _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token =
              await SecureStorage.readString(AppConstants.authTokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  Future<List<Post>> getNewsfeed({
    int page = 1,
    int limit = 20,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (radius != null) 'radius': radius,
      };

      final response =
          await _dio.get('/api/newsfeed', queryParameters: queryParams);

      return (response.data['posts'] as List)
          .map((json) => Post.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Post> createPost({
    required String content,
    PostType postType = PostType.text,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    LocationData? locationData,
  }) async {
    try {
      final data = {
        'content': content,
        'postType': postType.name.toUpperCase(),
        if (mediaUrl != null) 'mediaUrl': mediaUrl,
        if (mediaType != null) 'mediaType': mediaType,
        if (mediaSize != null) 'mediaSize': mediaSize,
        if (locationData != null)
          'locationData': {
            'latitude': locationData!.latitude,
            'longitude': locationData!.longitude,
            'address': locationData!.address,
            'placeName': locationData!.placeName,
          },
      };

      final response = await _dio.post('/api/newsfeed', data: data);
      return Post.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> likePost(String postId) async {
    try {
      await _dio.post('/api/newsfeed/$postId/like');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> unlikePost(String postId) async {
    try {
      await _dio.delete('/api/newsfeed/$postId/like');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> addComment({
    required String postId,
    required String content,
    String? parentId,
  }) async {
    try {
      final data = {
        'content': content,
        if (parentId != null) 'parentId': parentId,
      };

      await _dio.post('/api/newsfeed/$postId/comments', data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deleteComment(String commentId) async {
    try {
      await _dio.delete('/api/newsfeed/comments/$commentId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> sharePost(String postId) async {
    try {
      await _dio.post('/api/newsfeed/$postId/share');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deletePost(String postId) async {
    try {
      await _dio.delete('/api/newsfeed/$postId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<Post>> getUserPosts(String userId, {int page = 1}) async {
    try {
      final response =
          await _dio.get('/api/users/$userId/posts', queryParameters: {
        'page': page,
      });

      return (response.data['posts'] as List)
          .map((json) => Post.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet connection.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Server timeout. Please try again later.';
      case DioExceptionType.badResponse:
        final message = e.response?.data?['error'] ?? 'An error occurred';
        return message;
      case DioExceptionType.cancel:
        return 'Request cancelled.';
      case DioExceptionType.unknown:
        return 'Network error. Please check your connection.';
      default:
        return 'An unexpected error occurred.';
    }
  }
}
