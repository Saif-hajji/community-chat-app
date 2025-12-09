import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../features/auth/models/user_model.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/encryption/encryption_service.dart';

class AuthRepository {
  final Dio _dio;
  final EncryptionService _encryption;

  AuthRepository()
      : _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)),
        _encryption = EncryptionService() {
    _initializeDio();
  }

  void _initializeDio() {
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
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            await SecureStorage.delete(AppConstants.authTokenKey);
          }
          handler.next(error);
        },
      ),
    );
  }

  Future<User?> getCurrentUser() async {
    try {
      final token = await SecureStorage.readString(AppConstants.authTokenKey);
      if (token == null) return null;

      final response = await _dio.get('/auth/me');
      return User.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  Future<void> sendOTP(String phoneNumber) async {
    try {
      await _dio.post('/auth/send-otp', data: {'phone_number': phoneNumber});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<User> verifyOTP(String phoneNumber, String otp) async {
    try {
      final response = await _dio.post('/auth/verify-otp', data: {
        'phone_number': phoneNumber,
        'otp': otp,
        'public_key': _encryption.publicKey,
      });

      final user = User.fromJson(response.data['user']);
      final token = response.data['token'];

      // Save auth token
      await SecureStorage.writeString(AppConstants.authTokenKey, token);

      return user;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<User> updateProfile({
    required String userId,
    required String username,
    required String displayName,
    String? bio,
    String? avatarUrl,
  }) async {
    try {
      final data = {
        'username': username,
        'display_name': displayName,
        if (bio != null) 'bio': bio,
        if (avatarUrl != null) 'avatar_url': avatarUrl,
      };

      final response = await _dio.put('/users/$userId', data: data);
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
      await _dio.post('/users/location', data: {
        'latitude': latitude,
        'longitude': longitude,
        if (address != null) 'address': address,
      });
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<User>> searchNearbyUsers({
    required double latitude,
    required double longitude,
    double radius = 5.0,
  }) async {
    try {
      final response = await _dio.get('/users/nearby', queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'radius': radius,
      });

      return (response.data as List)
          .map((json) => User.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> sendFriendRequest(String userId) async {
    try {
      await _dio.post('/friends/request', data: {'user_id': userId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> acceptFriendRequest(String requestId) async {
    try {
      await _dio.post('/friends/accept', data: {'request_id': requestId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> declineFriendRequest(String requestId) async {
    try {
      await _dio.post('/friends/decline', data: {'request_id': requestId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> blockUser(String userId) async {
    try {
      await _dio.post('/users/block', data: {'user_id': userId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } catch (e) {
      // Ignore logout errors
    } finally {
      await SecureStorage.delete(AppConstants.authTokenKey);
    }
  }

  Future<void> deleteAccount() async {
    try {
      await _dio.delete('/users/account');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } finally {
      await SecureStorage.deleteAll();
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
        final message = e.response?.data?['message'] ?? 'An error occurred';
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
