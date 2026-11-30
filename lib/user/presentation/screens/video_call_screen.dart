// import 'dart:async';

// import 'package:agora_rtc_engine/agora_rtc_engine.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:user_app/user/core/constants/agora_constants.dart';
// import 'package:user_app/user/core/services/agora_service.dart';

// class VideoCallScreen extends StatefulWidget {
//   final String appointmentId;

//   const VideoCallScreen({super.key, required this.appointmentId});

//   @override
//   State<VideoCallScreen> createState() => _VideoCallScreenState();
// }

// class _VideoCallScreenState extends State<VideoCallScreen> {
//   final AgoraService _agoraService = AgoraService();
//   bool _remoteCameraOff = false;

//   int? _remoteUid;
//   bool _isJoined = false;
//   bool _isMuted = false;
//   bool _isCameraOff = false;
//   String? _remoteProfileImage;

//   Timer? _callTimer;
//   int _callSeconds = 0;

//   // TEMPORARY TEST TOKEN
//   // Don't commit this to GitHub.
//   static const String _token ='007eJxTYFC6tv9Xy5qrPNMvBR97u3JWvilfx7LVj7SmPsx403RRSStJgSEl0TDR1NDQxMTEPNXEwjIxKcnYzCjZ0sLSLNk8JdXM8OK0S1kNgYwMTG63GRihEMQXYfDNqrT0MUv0zw+2CA0tSzMK98o0Z2AAAGVzJr8=';
//   // static const String _channelId = 'test_call_001';

//   String get _channelId => widget.appointmentId;

//   @override
//   void initState() {
//     super.initState();
//     debugPrint('🔥 VideoCallScreen opened');
//     debugPrint('📞 Appointment ID: ${widget.appointmentId}');

//     _startCall();
//   }

//   @override
//   void dispose() {
//     _stopTimer();
//     _agoraService.engine.leaveChannel();
//     _agoraService.engine.release();

//     super.dispose();
//   }

//   Future<void> _startCall() async {
//     try {
//       final firebaseUid = FirebaseAuth.instance.currentUser!.uid;

//       final agoraUid = _agoraService.getAgoraUid(firebaseUid);

//       // 1. Ask for camera and microphone permission
//       await _agoraService.requestPermissions();

//       // 2. Initialize Agora
//       await _agoraService.initialize(AgoraConstants.appId);

//       // 3. Listen for other users joining/leaving
//       _agoraService.registerEventHandlers(
//         onUserJoined: (remoteUid) {
//           setState(() {
//             _remoteUid = remoteUid;
//             _remoteCameraOff = false;
//           });
//           _startTimer();
//         },
//         onUserOffline: (remoteUid) {
//           _stopTimer();
//           setState(() {
//             _remoteUid = null;
//             _remoteCameraOff = false;
//           });
//         },
//         onRemoteCameraChanged: (remoteUid, cameraOff) {
//           if (remoteUid == _remoteUid) {
//             setState(() {
//               _remoteCameraOff = cameraOff;
//             });
//           }
//         },
//       );

//       // 4. Enable camera
//       await _agoraService.enableVideo();

//       // 5. Join Agora channel
//       await _agoraService.joinChannel(
//         token: _token,
//         channelId: _channelId,
//         uid: agoraUid,
//       );

//       setState(() {
//         _isJoined = true;
//       });

//       await _fetchRemoteProfileImage();
//     } catch (e) {
//       debugPrint('Agora call error: $e');
//     }
//   }

//   void _startTimer() {
//     _callTimer?.cancel();
//     _callSeconds = 0;

//     _callTimer = Timer.periodic(const Duration(seconds: 1), (_) {
//       if (!mounted) return;

//       setState(() {
//         _callSeconds++;
//       });
//     });
//   }

//   void _stopTimer() {
//     _callTimer?.cancel();
//     _callTimer = null;
//   }

//   String _formatDuration(int seconds) {
//     final hours = seconds ~/ 3600;
//     final minutes = (seconds % 3600) ~/ 60;
//     final remainingSeconds = seconds % 60;

//     return '${hours.toString().padLeft(2, '0')}:'
//         '${minutes.toString().padLeft(2, '0')}:'
//         '${remainingSeconds.toString().padLeft(2, '0')}';
//   }

//   Future<void> _fetchRemoteProfileImage() async {
//     final currentUid = FirebaseAuth.instance.currentUser!.uid;

//     final appointmentDoc = await FirebaseFirestore.instance
//         .collection('appointments')
//         .doc(widget.appointmentId)
//         .get();

//     if (!appointmentDoc.exists) return;

//     final data = appointmentDoc.data()!;

//     final doctorId = data['doctorId'] as String;
//     final patientId = data['patientId'] as String;

//     final remoteUid = currentUid == patientId ? doctorId : patientId;

//     // Change this collection depending on where your profile data is stored.
//     final profileDoc = await FirebaseFirestore.instance
//         .collection('users')
//         .doc(remoteUid)
//         .get();

//     if (!profileDoc.exists) return;

//     final profileData = profileDoc.data()!;

//     if (mounted) {
//       setState(() {
//         _remoteProfileImage = profileData['profileImage'];
//       });
//     }
//   }

//   Future<void> _toggleMute() async {
//     final newMuteState = !_isMuted;

//     await _agoraService.muteMicrophone(newMuteState);

//     setState(() {
//       _isMuted = newMuteState;
//     });
//   }

//   Future<void> _toggleCamera() async {
//     final newCameraState = !_isCameraOff;

//     await _agoraService.toggleCamera(newCameraState);

//     setState(() {
//       _isCameraOff = newCameraState;
//     });
//   }

//   Future<void> _endCall() async {
//     _stopTimer();
//     await _agoraService.engine.leaveChannel();
//     await _agoraService.engine.release();

//     if (mounted) {
//       Navigator.pop(context);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Video Call'), centerTitle: true),
//       body: Stack(
//         children: [
//           Positioned(
//             top: 20,
//             left: 0,
//             right: 0,
//             child: Center(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 8,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.black54,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text(
//                   _remoteUid != null
//                       ? _formatDuration(_callSeconds)
//                       : 'Waiting for participant',
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // Remote user's video
//           Positioned.fill(
//             child: _remoteUid != null
//                 ? _remoteCameraOff
//                       ? _buildRemoteCameraOff()
//                       : AgoraVideoView(
//                           controller: VideoViewController.remote(
//                             rtcEngine: _agoraService.engine,
//                             canvas: VideoCanvas(uid: _remoteUid),
//                             connection: RtcConnection(channelId: _channelId),
//                           ),
//                         )
//                 : const Center(child: Text('Waiting for the other person...')),
//           ),

//           // Local camera preview
//           if (_isJoined)
//             Positioned(
//               top: 20,
//               right: 20,
//               width: 120,
//               height: 170,
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: _isCameraOff
//                     ? Container(
//                         color: Colors.black,
//                         child: const Center(
//                           child: Icon(
//                             Icons.videocam_off,
//                             color: Colors.white,
//                             size: 32,
//                           ),
//                         ),
//                       )
//                     : AgoraVideoView(
//                         controller: VideoViewController(
//                           rtcEngine: _agoraService.engine,
//                           canvas: VideoCanvas(uid: 0),
//                         ),
//                       ),
//               ),
//             ),

//           // Positioned(
//           //   bottom: 30,
//           //   left: 0,
//           //   right: 0,
//           //   child: Center(
//           //     child: FloatingActionButton(
//           //       onPressed: _toggleMute,
//           //       child: Icon(_isMuted ? Icons.mic_off : Icons.mic),
//           //     ),
//           //   ),
//           // ),
//           Positioned(
//             bottom: 30,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 FloatingActionButton(
//                   heroTag: 'mute_button',
//                   onPressed: _toggleMute,
//                   child: Icon(_isMuted ? Icons.mic_off : Icons.mic),
//                 ),

//                 const SizedBox(width: 20),

//                 FloatingActionButton(
//                   heroTag: 'camera_button',
//                   onPressed: _toggleCamera,
//                   child: Icon(
//                     _isCameraOff ? Icons.videocam_off : Icons.videocam,
//                   ),
//                 ),
//                 SizedBox(width: 20),
//                 FloatingActionButton(
//                   heroTag: 'end_call_button',
//                   backgroundColor: Colors.red,
//                   onPressed: _endCall,
//                   child: const Icon(Icons.call_end, color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRemoteCameraOff() {
//     return Container(
//       color: Colors.black,
//       child: Center(
//         child: CircleAvatar(
//           radius: 50,
//           backgroundImage: _remoteProfileImage != null
//               ? NetworkImage(_remoteProfileImage!)
//               : null,
//           child: _remoteProfileImage == null
//               ? const Icon(Icons.person, size: 50)
//               : null,
//         ),
//       ),
//     );
//   }
// }



import 'dart:async';
import 'dart:ui';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:user_app/user/core/constants/agora_constants.dart';
import 'package:user_app/user/core/services/agora_service.dart';

class VideoCallScreen extends StatefulWidget {
  final String appointmentId;

  const VideoCallScreen({super.key, required this.appointmentId});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  final AgoraService _agoraService = AgoraService();
  bool _remoteCameraOff = false;

  int? _remoteUid;
  bool _isJoined = false;
  bool _isMuted = false;
  bool _isCameraOff = false;
  String? _remoteProfileImage;

  Timer? _callTimer;
  int _callSeconds = 0;

  // Keep your existing token locally.
  // Rotate the exposed token before publishing the project.
  static const String _token = '007eJxTYDi6UfbqtNd3l5YHSXFwfTu6Q4tBSHfD4tt31j7f+maC6HdRBYaURMNEU0NDExMT81QTC8vEpCRjM6NkSwtLs2TzlFQzwy/Kr7MaAhkZ1FQjWBkZIBDEF2HwDqxyMvPItagoLHHJjMxJi4rKNGZgAAD7riXV';

  String get _channelId => widget.appointmentId;

  @override
  void initState(){
    super.initState();
    debugPrint('🔥 VideoCallScreen opened');
    debugPrint('📞 Appointment ID: ${widget.appointmentId}');

    _startCall();
  }

  @override 
  void dispose() {
    _stopTimer();
    _agoraService.engine.leaveChannel();
    _agoraService.engine.release();

    super.dispose();
  }

  Future<void> _startCall() async {
    try {
      final firebaseUid = FirebaseAuth.instance.currentUser!.uid;

      final agoraUid = _agoraService.getAgoraUid(firebaseUid);

      // 1. Ask for camera and microphone permission
      await _agoraService.requestPermissions();

      // 2. Initialize Agora
      await _agoraService.initialize(AgoraConstants.appId);

      // 3. Listen for other users joining/leaving
      _agoraService.registerEventHandlers(
        onUserJoined: (remoteUid) {
          setState(() {
            _remoteUid = remoteUid;
            _remoteCameraOff = false;
          });
          _startTimer();
        },
        onUserOffline: (remoteUid) {
          _stopTimer();
          setState(() {
            _remoteUid = null;
            _remoteCameraOff = false;
          });
        },
        onRemoteCameraChanged: (remoteUid, cameraOff) {
          if (remoteUid == _remoteUid) {
            setState(() {
              _remoteCameraOff = cameraOff;
            });
          }
        },
      );

      // 4. Enable camera
      await _agoraService.enableVideo();

      // 5. Join Agora channel
      await _agoraService.joinChannel(
        token: _token,
        channelId: _channelId,
        uid: agoraUid,
      );

      setState(() {
        _isJoined = true;
      });

      await _fetchRemoteProfileImage();
    } catch (e) {
      debugPrint('Agora call error: $e');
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
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final remainingSeconds = seconds % 60;

    return '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  Future<void> _fetchRemoteProfileImage() async {
    final currentUid = FirebaseAuth.instance.currentUser!.uid;

    final appointmentDoc = await FirebaseFirestore.instance
        .collection('appointments')
        .doc(widget.appointmentId)
        .get();

    if (!appointmentDoc.exists) return;

    final data = appointmentDoc.data()!;

    final doctorId = data['doctorId'] as String;
    final patientId = data['patientId'] as String;

    final remoteUid = currentUid == patientId ? doctorId : patientId;

    // Change this collection depending on where your profile data is stored.
    final profileDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(remoteUid)
        .get();

    if (!profileDoc.exists) return;

    final profileData = profileDoc.data()!;

    if (mounted) {
      setState(() {
        _remoteProfileImage = profileData['profileImage'];
      });
    }
  }

  Future<void> _toggleMute() async {
    final newMuteState = !_isMuted;

    await _agoraService.muteMicrophone(newMuteState);

    setState(() {
      _isMuted = newMuteState;
    });
  }

  Future<void> _toggleCamera() async {
    final newCameraState = !_isCameraOff;

    await _agoraService.toggleCamera(newCameraState);

    setState(() {
      _isCameraOff = newCameraState;
    });
  }

  Future<void> _endCall() async {
    _stopTimer();
    await _agoraService.engine.leaveChannel();
    await _agoraService.engine.release();

    if (mounted) {
      Navigator.pop(context);
    }
  }

  // Updated UI only
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Remote participant's video
          if (_remoteUid != null)
            _remoteCameraOff
                ? _buildRemoteCameraOff()
                : AgoraVideoView(
                    controller: VideoViewController.remote(
                      rtcEngine: _agoraService.engine,
                      canvas: VideoCanvas(uid: _remoteUid),
                      connection: RtcConnection(channelId: _channelId),
                    ),
                  )
          else
            Container(
              color: const Color(0xFF0B1220),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.08),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.18),
                        ),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white70,
                        size: 44,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Waiting for the other person...',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Top gradient for readable status
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                16,
                MediaQuery.of(context).padding.top + 12,
                16,
                30,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.60),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Row(
                children: [
                  _glassIconButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: _endCall,
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _remoteUid != null
                          ? const Color(0xFF3DDC84)
                          : const Color(0xFFFFC46B),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Video Consultation',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _remoteUid != null
                              ? 'Connected • ${_formatDuration(_callSeconds)}'
                              : 'Waiting for participant',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Floating local camera preview
          if (_isJoined)
            Positioned(
              top: MediaQuery.of(context).padding.top + 76,
              right: 18,
              width: 112,
              height: 158,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF16202E),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.30),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: _isCameraOff
                    ? const Center(
                        child: Icon(
                          Icons.videocam_off_rounded,
                          size: 30,
                          color: Colors.white70,
                        ),
                      )
                    : AgoraVideoView(
                        controller: VideoViewController(
                          rtcEngine: _agoraService.engine,
                          canvas: const VideoCanvas(uid: 0),
                        ),
                      ),
              ),
            ),

          // Bottom glass-style call controls
          if (_isJoined)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 24,
              left: 0,
              right: 0,
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.18),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _callControlButton(
                            icon: _isMuted
                                ? Icons.mic_off_rounded
                                : Icons.mic_rounded,
                            active: _isMuted,
                            onTap: _toggleMute,
                            // label: _isMuted ? 'Unmute' : 'Mute',
                          ),
                          const SizedBox(width: 16),
                          _callControlButton(
                            icon: _isCameraOff
                                ? Icons.videocam_off_rounded
                                : Icons.videocam_rounded,
                            active: _isCameraOff,
                            onTap: _toggleCamera,
                            // label: _isCameraOff ? 'Camera on' : 'Camera',
                          ),
                          const SizedBox(width: 16),
                          _callControlButton(
                            icon: Icons.call_end_rounded,
                            active: false,
                            onTap: _endCall,
                            // label: 'End call',
                            endCall: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // New UI helper: glass-style circular button
  Widget _glassIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(0.20),
          ),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 17,
        ),
      ),
    );
  }

  // New UI helper: microphone, camera and end-call buttons
  Widget _callControlButton({
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
    // required String label,
    bool endCall = false,
  }) {
    return Semantics(
      button: true,
      // label: label,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 58,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: endCall
                      ? const Color(0xFFE53935)
                      : active
                          ? Colors.white
                          : Colors.white.withOpacity(0.18),
                  shape: BoxShape.circle,
                  boxShadow: endCall
                      ? [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  icon,
                  color: endCall
                      ? Colors.white
                      : active
                          ? const Color(0xFF0B1220)
                          : Colors.white,
                  size: 23,
                ),
              ),
              const SizedBox(height: 7),
              // Text(
              //   label,
              //   maxLines: 1,
              //   style: const TextStyle(
              //     color: Colors.white,
              //     fontSize: 10,
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRemoteCameraOff() {
    return Container(
      color: Colors.black,
      child: Center(
        child: CircleAvatar(
          radius: 50,
          backgroundImage: _remoteProfileImage != null
              ? NetworkImage(_remoteProfileImage!)
              : null,
          child: _remoteProfileImage == null
              ? const Icon(Icons.person, size: 50)
              : null,
        ),
      ),
    );
  }
}
