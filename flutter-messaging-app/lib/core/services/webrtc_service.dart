import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../../core/constants/app_constants.dart';

class WebRTCService {
  static final WebRTCService _instance = WebRTCService._internal();
  factory WebRTCService() => _instance;
  WebRTCService._internal();

  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  MediaStream? _remoteStream;
  IO.Socket? _socket;
  final List<RTCIceCandidate> _pendingCandidates = [];

  Future<void> initialize({required String userId}) async {
    // Initialize socket connection
    _socket = IO.io(AppConstants.wsUrl, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    _socket!.connect();

    // Initialize peer connection
    await _createPeerConnection();

    // Listen for socket events
    _setupSocketListeners();
  }

  Future<void> _createPeerConnection() async {
    final configuration = <String, dynamic>{
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
        {
          'urls': 'turn:your-turn-server.com:3478',
          'username': 'user',
          'credential': 'pass',
        },
      ],
    };

    _peerConnection = await createPeerConnection(configuration);

    // Listen for peer connection events
    _peerConnection!.onIceCandidate = (RTCIceCandidate candidate) {
      _socket!.emit('ice-candidate', {
        'candidate': candidate.toMap(),
      });
    };

    _peerConnection!.onAddStream = (MediaStream stream) {
      _remoteStream = stream;
    };

    _peerConnection!.onConnectionState = (RTCPeerConnectionState state) {
      print('Connection state: $state');
    };
  }

  void _setupSocketListeners() {
    _socket!.on('offer', (data) async {
      await _handleOffer(data);
    });

    _socket!.on('answer', (data) async {
      await _handleAnswer(data);
    });

    _socket!.on('ice-candidate', (data) async {
      await _handleIceCandidate(data);
    });

    _socket!.on('user-disconnected', (data) {
      _hangUp();
    });
  }

  Future<void> createOffer({
    required String recipientId,
    required bool isVideo,
  }) async {
    try {
      // Get user media
      _localStream =
          await navigator.mediaDevices.getUserMedia(<String, dynamic>{
        'audio': true,
        'video': isVideo,
      });

      // Add local stream to peer connection
      await _peerConnection!.addStream(_localStream!);

      // Create offer
      final offer = await _peerConnection!.createOffer();
      await _peerConnection!.setLocalDescription(offer);

      // Send offer to recipient
      _socket!.emit('call-offer', {
        'recipientId': recipientId,
        'offer': offer.toMap(),
        'isVideo': isVideo,
      });
    } catch (e) {
      throw Exception('Failed to create offer: $e');
    }
  }

  Future<void> _handleOffer(Map<String, dynamic> data) async {
    try {
      final offer = RTCSessionDescription(data['offer'], data['type']);

      await _peerConnection!.setRemoteDescription(offer);

      // Get user media
      _localStream =
          await navigator.mediaDevices.getUserMedia(<String, dynamic>{
        'audio': true,
        'video': data['isVideo'] ?? false,
      });

      // Add local stream to peer connection
      await _peerConnection!.addStream(_localStream!);

      // Create answer
      final answer = await _peerConnection!.createAnswer();
      await _peerConnection!.setLocalDescription(answer);

      // Send answer back
      _socket!.emit('call-answer', {
        'answer': answer.toMap(),
        'senderId': data['senderId'],
      });
    } catch (e) {
      throw Exception('Failed to handle offer: $e');
    }
  }

  Future<void> _handleAnswer(Map<String, dynamic> data) async {
    try {
      final answer = RTCSessionDescription(data['answer'], data['type']);
      await _peerConnection!.setRemoteDescription(answer);
    } catch (e) {
      throw Exception('Failed to handle answer: $e');
    }
  }

  Future<void> _handleIceCandidate(Map<String, dynamic> data) async {
    try {
      final candidate = RTCIceCandidate(
        data['candidate']['candidate'],
        data['candidate']['sdpMid'],
        data['candidate']['sdpMLineIndex'],
      );

      await _peerConnection!.addCandidate(candidate);
    } catch (e) {
      throw Exception('Failed to handle ICE candidate: $e');
    }
  }

  Future<void> _answerCall({
    required String senderId,
    required bool isVideo,
  }) async {
    try {
      // Get user media
      _localStream =
          await navigator.mediaDevices.getUserMedia(<String, dynamic>{
        'audio': true,
        'video': isVideo,
      });

      // Add local stream to peer connection
      await _peerConnection!.addStream(_localStream!);

      // Send call accepted
      _socket!.emit('call-accepted', {
        'senderId': senderId,
      });
    } catch (e) {
      throw Exception('Failed to answer call: $e');
    }
  }

  Future<void> _rejectCall(String senderId) async {
    _socket!.emit('call-rejected', {
      'senderId': senderId,
    });
  }

  Future<void> _hangUp() async {
    try {
      await _localStream?.dispose();
      await _remoteStream?.dispose();
      await _peerConnection?.close();

      _localStream = null;
      _remoteStream = null;
      _peerConnection = null;

      _socket!.emit('call-ended');
    } catch (e) {
      print('Error hanging up: $e');
    }
  }

  Future<void> _toggleMute(bool isMuted) async {
    if (_localStream != null) {
      final audioTrack = _localStream!.getAudioTracks()[0];
      audioTrack.enabled = !isMuted;
    }
  }

  Future<void> _toggleVideo(bool isVideoOff) async {
    if (_localStream != null) {
      final videoTrack = _localStream!.getVideoTracks()[0];
      videoTrack.enabled = !isVideoOff;
    }
  }

  Future<void> _toggleSpeaker(bool isSpeakerOn) async {
    if (_remoteStream != null) {
      final audioTrack = _remoteStream!.getAudioTracks()[0];
      audioTrack.enabled = isSpeakerOn;
    }
  }

  MediaStream? get localStream => _localStream;
  MediaStream? get remoteStream => _remoteStream;
  RTCPeerConnection? get peerConnection => _peerConnection;
}

class CallService {
  final WebRTCService _webRTCService;
  final Ref _ref;

  CallService(this._webRTCService, this._ref);

  Future<void> initializeCall(String userId) async {
    await _webRTCService.initialize(userId: userId);
  }

  Future<void> makeCall({
    required String recipientId,
    required bool isVideo,
  }) async {
    await _webRTCService.createOffer(
      recipientId: recipientId,
      isVideo: isVideo,
    );
  }

  Future<void> answerCall({
    required String senderId,
    required bool isVideo,
  }) async {
    await _webRTCService._answerCall(
      senderId: senderId,
      isVideo: isVideo,
    );
  }

  Future<void> rejectCall(String senderId) async {
    await _webRTCService._rejectCall(senderId);
  }

  Future<void> hangUp() async {
    await _webRTCService._hangUp();
  }

  Future<void> toggleMute(bool isMuted) async {
    await _webRTCService._toggleMute(isMuted);
  }

  Future<void> toggleVideo(bool isVideoOff) async {
    await _webRTCService._toggleVideo(isVideoOff);
  }

  Future<void> toggleSpeaker(bool isSpeakerOn) async {
    await _webRTCService._toggleSpeaker(isSpeakerOn);
  }
}

// Providers
final webRTCServiceProvider = Provider<WebRTCService>((ref) => WebRTCService());

final callServiceProvider = Provider<CallService>((ref) {
  return CallService(ref.read(webRTCServiceProvider), ref);
});
