import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../features/auth/models/user_model.dart';

class UserRepository {
  final Dio _dio;

  UserRepository() : _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)) {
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

  Future<List<User>> searchNearbyUsers({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  }) async {
    try {
      final response = await _dio.get('/api/users/nearby', queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'radius': radius,
      });

      return (response.data['users'] as List)
          .map((json) => User.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> sendFriendRequest(String userId) async {
    try {
      await _dio.post('/api/friends/request', data: {'userId': userId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> acceptFriendRequest(String requestId) async {
    try {
      await _dio.post('/api/friends/accept', data: {'requestId': requestId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> declineFriendRequest(String requestId) async {
    try {
      await _dio.post('/api/friends/decline', data: {'requestId': requestId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<User>> getFriends() async {
    try {
      final response = await _dio.get('/api/friends');

      return (response.data['friends'] as List)
          .map((json) => User.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<User>> getFriendRequests() async {
    try {
      final response = await _dio.get('/api/friends/requests');

      return (response.data['requests'] as List)
          .map((json) => User.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> blockUser(String userId) async {
    try {
      await _dio.post('/api/users/block', data: {'userId': userId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> unblockUser(String userId) async {
    try {
      await _dio.delete('/api/users/block/$userId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<User>> getBlockedUsers() async {
    try {
      final response = await _dio.get('/api/users/blocked');

      return (response.data['blocked'] as List)
          .map((json) => User.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<User> getUserProfile(String userId) async {
    try {
      final response = await _dio.get('/api/users/$userId');
      return User.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> updateLocation({
    required double latitude,
    required double longitude,
    String? address,
  }) async {
    try {
      await _dio.post('/api/users/location', data: {
        'latitude': latitude,
        'longitude': longitude,
        if (address != null) 'address': address,
      });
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
