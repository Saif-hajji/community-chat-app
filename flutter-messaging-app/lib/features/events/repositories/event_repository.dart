import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/secure_storage.dart';
import '../models/event_model.dart';

class EventRepository {
  final Dio _dio;

  EventRepository() : _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)) {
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

  Future<List<Event>> getEvents({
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
          await _dio.get('/api/events', queryParameters: queryParams);

      return (response.data['events'] as List)
          .map((json) => Event.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Event> createEvent({
    required String title,
    String? description,
    required String location,
    required double latitude,
    required double longitude,
    required DateTime startTime,
    required DateTime endTime,
    int? maxAttendees,
    bool isPublic = false,
    Map<String, dynamic>? settings,
  }) async {
    try {
      final data = {
        'title': title,
        'description': description,
        'location': location,
        'latitude': latitude,
        'longitude': longitude,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
        'maxAttendees': maxAttendees,
        'isPublic': isPublic,
        if (settings != null) 'settings': settings,
      };

      final response = await _dio.post('/api/events', data: data);
      return Event.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Event> getEvent(String eventId) async {
    try {
      final response = await _dio.get('/api/events/$eventId');
      return Event.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> updateEvent({
    required String eventId,
    String? title,
    String? description,
    String? location,
    double? latitude,
    double? longitude,
    DateTime? startTime,
    DateTime? endTime,
    int? maxAttendees,
    bool? isPublic,
    Map<String, dynamic>? settings,
  }) async {
    try {
      final data = {
        if (title != null) 'title': title,
        if (description != null) 'description': description,
        if (location != null) 'location': location,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (startTime != null) 'startTime': startTime!.toIso8601String(),
        if (endTime != null) 'endTime': endTime!.toIso8601String(),
        if (maxAttendees != null) 'maxAttendees': maxAttendees,
        if (isPublic != null) 'isPublic': isPublic,
        if (settings != null) 'settings': settings,
      };

      await _dio.put('/api/events/$eventId', data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deleteEvent(String eventId) async {
    try {
      await _dio.delete('/api/events/$eventId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> joinEvent(String eventId) async {
    try {
      await _dio.post('/api/events/$eventId/join');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> leaveEvent(String eventId) async {
    try {
      await _dio.post('/api/events/$eventId/leave');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> updateRSVP({
    required String eventId,
    required EventParticipantStatus status,
  }) async {
    try {
      await _dio.put('/api/events/$eventId/rsvp', data: {
        'status': status.name.toUpperCase(),
      });
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<EventParticipant>> getParticipants(String eventId) async {
    try {
      final response = await _dio.get('/api/events/$eventId/participants');

      return (response.data['participants'] as List)
          .map((json) => EventParticipant.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<Event>> getMyEvents() async {
    try {
      final response = await _dio.get('/api/events/my-events');

      return (response.data['events'] as List)
          .map((json) => Event.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<List<Event>> searchEvents({
    required String query,
    double? latitude,
    double? longitude,
    double? radius,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'q': query,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        if (radius != null) 'radius': radius,
      };

      final response =
          await _dio.get('/api/events/search', queryParameters: queryParams);

      return (response.data['events'] as List)
          .map((json) => Event.fromJson(json))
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
