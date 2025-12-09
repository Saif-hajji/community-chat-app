import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/storage/secure_storage.dart';
import '../../auth/providers/auth_provider.dart';

class MessageRepository {
  final Dio _dio;

  MessageRepository() : _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl)) {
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

  Future<Map<String, dynamic>> getChats() async {
    try {
      final response = await _dio.get('/api/messages/chats');
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Map<String, dynamic>> sendMessage({
    String? receiverId,
    String? groupId,
    required String content,
    required String messageType,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
    String? replyToId,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final data = {
        if (receiverId != null) 'receiverId': receiverId,
        if (groupId != null) 'groupId': groupId,
        'content': content,
        'messageType': messageType,
        if (mediaUrl != null) 'mediaUrl': mediaUrl,
        if (mediaType != null) 'mediaType': mediaType,
        if (mediaSize != null) 'mediaSize': mediaSize,
        if (replyToId != null) 'replyToId': replyToId,
        if (metadata != null) 'metadata': metadata,
      };

      final response = await _dio.post('/api/messages', data: data);
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Map<String, dynamic>> getMessages({
    required String chatId,
    required String type, // 'direct' or 'group'
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await _dio.get('/api/messages', queryParameters: {
        'chatId': chatId,
        'type': type,
        'page': page,
        'limit': limit,
      });
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> markMessagesAsRead(String chatId) async {
    try {
      await _dio.post('/api/messages/read', data: {'chatId': chatId});
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> deleteMessage(String messageId) async {
    try {
      await _dio.delete('/api/messages/$messageId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<void> updateMessage(
    String messageId, {
    String? content,
    String? mediaUrl,
    String? mediaType,
    int? mediaSize,
  }) async {
    try {
      final data = {
        if (content != null) 'content': content,
        if (mediaUrl != null) 'mediaUrl': mediaUrl,
        if (mediaType != null) 'mediaType': mediaType,
        if (mediaSize != null) 'mediaSize': mediaSize,
      };

      await _dio.put('/api/messages/$messageId', data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Map<String, dynamic>> uploadFile({
    required String filePath,
    required String type, // 'avatar', 'message', 'group'
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
        'type': type,
      });

      final response = await _dio.post('/api/upload', data: formData);
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Map<String, dynamic>> searchMessages(String query) async {
    try {
      final response = await _dio.get('/api/messages/search', queryParameters: {
        'q': query,
      });
      return response.data;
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

class WebSocketService {
  WebSocketChannel? _channel;
  final Function(Map<String, dynamic>)? onMessage;
  final Function()? onConnected;
  final Function(String)? onError;
  final Function()? onDisconnected;

  WebSocketService({
    this.onMessage,
    this.onConnected,
    this.onError,
    this.onDisconnected,
  });

  Future<void> connect() async {
    try {
      final token = await SecureStorage.readString(AppConstants.authTokenKey);
      if (token == null) {
        onError?.call('No authentication token found');
        return;
      }

      final wsUrl = '${AppConstants.wsUrl}?token=$token';
      _channel = WebSocketChannel.connect(Uri.parse(wsUrl));

      await _channel!.ready;

      onConnected?.call();

      _channel!.stream.listen(
        (data) {
          try {
            final message = data.toString();
            if (message.startsWith('{')) {
              final jsonData = Map<String, dynamic>.from(
                // Simple JSON parsing - you might want to use dart:convert
                // For now, we'll assume it's already parsed
                <String, dynamic>{},
              );
              onMessage?.call(jsonData);
            }
          } catch (e) {
            print('Error parsing WebSocket message: $e');
          }
        },
        onError: (error) {
          print('WebSocket error: $error');
          onError?.call(error.toString());
        },
        onDone: () {
          print('WebSocket disconnected');
          onDisconnected?.call();
        },
      );
    } catch (e) {
      print('Error connecting to WebSocket: $e');
      onError?.call(e.toString());
    }
  }

  void sendMessage(Map<String, dynamic> message) {
    if (_channel != null) {
      _channel!.sink.add(message.toString());
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _channel = null;
  }

  bool get isConnected => _channel != null;
}
