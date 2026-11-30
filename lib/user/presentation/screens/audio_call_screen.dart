import 'dart:async';

import 'package:flutter/material.dart';
import 'package:user_app/user/core/constants/agora_constants.dart';
import 'package:user_app/user/core/services/agora_service.dart';

class AudioCallScreen extends StatefulWidget {
  final String appointmentId;

  const AudioCallScreen({super.key, required this.appointmentId});

  @override
  State<AudioCallScreen> createState() => _AudioCallScreenState();
}

class _AudioCallScreenState extends State<AudioCallScreen> {
  final AgoraService _agoraService = AgoraService();
  bool _isJoined = false;
  bool _isMuted = false;
  int? _remoteUid;

  Timer? _callTimer;
  int _callSeconds = 0;

  static const String _token =
      '007eJxTYDi6UfbqtNd3l5YHSXFwfTu6Q4tBSHfD4tt31j7f+maC6HdRBYaURMNEU0NDExMT81QTC8vEpCRjM6NkSwtLs2TzlFQzwy/Kr7MaAhkZ1FQjWBkZIBDEF2HwDqxyMvPItagoLHHJjMxJi4rKNGZgAAD7riXV';
  String get _channelId => widget.appointmentId;

  @override
  void initState() {
    super.initState();

    _startCall();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  Future<void> _startCall() async {
    try {
      final hasPermission = await _agoraService.requestMicrophonePermission();

      if (!hasPermission) {
        debugPrint("❌ Microphone permission denied");
        return;
      }

      await _agoraService.initialize(AgoraConstants.appId);

      _agoraService.registerEventHandlers(
        onUserJoined: (remoteUid) {
          if (!mounted) return;

          setState(() {
            _remoteUid = remoteUid;
          });
          _startTimer();
        },

        onUserOffline: (remoteUid) {
          if (!mounted) return;
          _stopTimer();
          setState(() {
            _remoteUid = null;
          });
        },
        onRemoteCameraChanged: (uid, state) {
          // Audio call doesn't use remote camera
        },
      );

      await _agoraService.joinAudioChannel(
        token: _token,
        channelId: _channelId,
        uid: 0,
      );

      setState(() {
        _isJoined = true;
      });
    } catch (e) {
      debugPrint("❌ Audio call error: $e");
    }
  }

  void _startTimer() {
    _callTimer?.cancel();
    _callSeconds = 0;

    _callTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      setState(() {
        _callSeconds++;
      });
    });
  }

  void _stopTimer() {
    _callTimer?.cancel();
    _callTimer = null;
  }

  String _formatDuration(int seconds) {
    final minutes = (seconds % 3600) ~/ 60;
    final remainingSeconds = seconds % 60;
    final hours = seconds ~/ 3600;

    return '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Audio Call"),
        backgroundColor: Colors.black,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(radius: 55, child: Icon(Icons.person, size: 60)),

          const SizedBox(height: 20),
          Text(
            _remoteUid != null ? "Connected" : "Calling...",
            style: const TextStyle(color: Colors.white, fontSize: 22),
          ),

          const SizedBox(height: 8),

          Text(
            _remoteUid != null
                ? _formatDuration(_callSeconds)
                : "Waiting for participant",
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),

          const SizedBox(height: 20),

          Text(
            "Appointment ID:\n${widget.appointmentId}",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 60),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FloatingActionButton(
                heroTag: "mute",
                onPressed: () async {
                  _isMuted = !_isMuted;

                  await _agoraService.muteMicrophone(_isMuted);

                  setState(() {});
                },

                child: Icon(_isMuted ? Icons.mic_off : Icons.mic),
              ),

              const SizedBox(width: 30),

              FloatingActionButton(
                heroTag: "end",
                backgroundColor: Colors.red,

                onPressed: () async {
                  _stopTimer();
                  await _agoraService.engine.leaveChannel();

                  Navigator.pop(context);
                },

                child: const Icon(Icons.call_end, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
