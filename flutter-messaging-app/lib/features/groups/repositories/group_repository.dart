import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/secure_storage.dart';
import '../models/group_model.dart';

class GroupRepository {
  final Dio _dio;

  GroupRepository() : _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)) {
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

  Future<List<Group>> getGroups() async {
    try {
      final response = await _dio.get('/api/groups');

      return (response.data['groups'] as List)
          .map((json) => Group.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Group> createGroup({
    required String name,
    String? description,
    bool isPublic = false,
    int maxMembers = 200,
    double? latitude,
    double? longitude,
    double? radius,
    List<String>? memberIds,
  }) async {
    try {
      final data = {
        'name': name,
        'description': description,
        'isPublic': isPublic,
        'maxMembers': maxMembers,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (radius != null) 'radius': radius,
        if (memberIds != null) 'memberIds': memberIds,
      };

      final response = await _dio.post('/api/groups', data: data);
      return Group.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Group> getGroup(String groupId) async {
    try {
      final response = await _dio.get('/api/groups/$groupId');
      return Group.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> updateGroup({
    required String groupId,
    String? name,
    String? description,
    String? avatarUrl,
    bool? isPublic,
    int? maxMembers,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    try {
      final data = {
        if (name != null) 'name': name,
        if (description != null) 'description': description,
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
        if (isPublic != null) 'isPublic': isPublic,
        if (maxMembers != null) 'maxMembers': maxMembers,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (radius != null) 'radius': radius,
      };

      await _dio.put('/api/groups/$groupId', data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deleteGroup(String groupId) async {
    try {
      await _dio.delete('/api/groups/$groupId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> addMember({
    required String groupId,
    required String userId,
    String role = 'MEMBER',
  }) async {
    try {
      await _dio.post('/api/groups/$groupId/members', data: {
        'userId': userId,
        'role': role,
      });
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> removeMember({
    required String groupId,
    required String userId,
  }) async {
    try {
      await _dio.delete('/api/groups/$groupId/members/$userId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> updateMemberRole({
    required String groupId,
    required String userId,
    required String role,
  }) async {
    try {
      await _dio.put('/api/groups/$groupId/members/$userId', data: {
        'role': role,
      });
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<GroupMember>> getMembers(String groupId) async {
    try {
      final response = await _dio.get('/api/groups/$groupId/members');

      return (response.data['members'] as List)
          .map((json) => GroupMember.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<Group>> searchGroups({
    String? query,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (query != null) queryParams['q'] = query;
      if (latitude != null) queryParams['latitude'] = latitude;
      if (longitude != null) queryParams['longitude'] = longitude;
      if (radius != null) queryParams['radius'] = radius;

      final response =
          await _dio.get('/api/groups/search', queryParameters: queryParams);

      return (response.data['groups'] as List)
          .map((json) => Group.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> joinGroup({
    required String groupId,
    String? inviteCode,
  }) async {
    try {
      final data = {
        if (inviteCode != null) 'inviteCode': inviteCode,
      };

      await _dio.post('/api/groups/$groupId/join', data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> leaveGroup(String groupId) async {
    try {
      await _dio.post('/api/groups/$groupId/leave');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<String> generateInviteCode(String groupId) async {
    try {
      final response = await _dio.post('/api/groups/$groupId/invite');
      return response.data['inviteCode'];
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Group> joinByInviteCode(String inviteCode) async {
    try {
      final response = await _dio.post('/api/groups/join-by-code', data: {
        'inviteCode': inviteCode,
      });
      return Group.fromJson(response.data);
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
