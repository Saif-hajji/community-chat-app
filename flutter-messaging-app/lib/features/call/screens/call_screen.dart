import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CallScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> callData;

  const CallScreen({
    super.key,
    required this.callData,
  });

  @override
  ConsumerState<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends ConsumerState<CallScreen> {
  bool _isConnected = false;
  bool _isMuted = false;
  bool _isSpeakerOn = false;
  bool _isVideoOn = false;

  @override
  void initState() {
    super.initState();
    _initializeCall();
  }

  Future<void> _initializeCall() async {
    // Simulate call initialization
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isConnected = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isVideoCall = widget.callData['isVideo'] ?? false;
    final recipientName = widget.callData['recipientName'] ?? 'Unknown';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => _endCall(),
          icon: const Icon(Icons.close, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Remote video (for video calls)
            Expanded(
              child: Container(
                color: Colors.grey[900],
                child: isVideoCall
                    ? _buildRemoteVideo()
                    : _buildVoiceCallUI(recipientName),
              ),
            ),

            // Call controls
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Mute/Unmute
                  GestureDetector(
                    onTap: _toggleMute,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: _isMuted ? Colors.red : Colors.grey[700],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isMuted ? Icons.mic_off : Icons.mic,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),

                  // Speaker
                  GestureDetector(
                    onTap: _toggleSpeaker,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color:
                            _isSpeakerOn ? Colors.grey[700] : Colors.grey[800],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isSpeakerOn ? Icons.volume_up : Icons.volume_down,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),

                  // Video toggle (for video calls)
                  if (isVideoCall)
                    GestureDetector(
                      onTap: _toggleVideo,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color:
                              _isVideoOn ? Colors.grey[700] : Colors.grey[800],
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _isVideoOn ? Icons.videocam : Icons.videocam_off,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),

                  // End call
                  GestureDetector(
                    onTap: _endCall,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.call_end,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoiceCallUI(String recipientName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 80,
          backgroundColor: Colors.grey[700],
          child: Icon(
            Icons.person,
            size: 80,
            color: Colors.grey[400],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          recipientName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _isConnected ? 'Connected' : 'Connecting...',
          style: TextStyle(
            color: _isConnected ? Colors.green : Colors.grey,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildRemoteVideo() {
    return Container(
      color: Colors.grey[900],
      child: const Center(
        child: Text(
          'Video call functionality not available',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });
  }

  void _toggleSpeaker() {
    setState(() {
      _isSpeakerOn = !_isSpeakerOn;
    });
  }

  void _toggleVideo() {
    setState(() {
      _isVideoOn = !_isVideoOn;
    });
  }

  void _endCall() {
    if (mounted) {
      Navigator.pop(context);
    }
  }
}
