import 'package:flutter_riverpod/flutter_riverpod.dart';

class CallNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  CallNotifier() : super(const AsyncValue.data({}));

  Future<void> makeCall({
    required String recipientId,
    required String recipientName,
    required bool isVideo,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      // TODO: Implement WebRTC call setup
      final callData = {
        'recipientId': recipientId,
        'recipientName': recipientName,
        'isVideo': isVideo,
        'isIncoming': false,
        'status': 'initiating',
      };
      
      state = AsyncValue.data(callData);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> answerCall(Map<String, dynamic> incomingCall) async {
    try {
      // TODO: Implement WebRTC call answer
      final callData = {
        ...incomingCall,
        'isIncoming': true,
        'status': 'connected',
      };
      
      state = AsyncValue.data(callData);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  void endCall() {
    state = const AsyncValue.data({});
  }
}

final callProvider = StateNotifierProvider<CallNotifier, AsyncValue<Map<String, dynamic>>>((ref) {
  return CallNotifier();
});