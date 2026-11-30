
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:user_app/user/domain/entities/ai_message.dart';
// import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_bloc.dart';
// import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_event.dart';
// import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_state.dart';
// import 'package:user_app/user/presentation/screens/doctors_list_screen.dart';

// class AiSymptomCheckerScreen extends StatefulWidget {
//   const AiSymptomCheckerScreen({super.key});

//   @override
//   State<AiSymptomCheckerScreen> createState() =>
//       _AiSymptomCheckerScreenState();
// }

// class _AiSymptomCheckerScreenState
//     extends State<AiSymptomCheckerScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final ScrollController _scrollController = ScrollController();

//   void _sendMessage() {
//     final message = _controller.text.trim();

//     if (message.isEmpty) return;

//     context.read<AiBloc>().add(SendAiMessage(message));
//     _controller.clear();
//   }

//   void _scrollToBottom() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }


// Widget _messageBubble(AiMessage message) {
//   final displayContent = message.isUser
//       ? message.content
//       : message.content
//           .replaceAll(
//             RegExp(r'^\s*\*{0,2}Specialty:\s*.+?\*{0,2}\s*$', multiLine: true, caseSensitive: false),
//             '',
//           )
//           .trim();

//   return Align(
//     alignment: message.isUser
//         ? Alignment.centerRight
//         : Alignment.centerLeft,
//     child: Container(
//       constraints: BoxConstraints(
//         maxWidth: MediaQuery.of(context).size.width * 0.78,
//       ),
//       margin: const EdgeInsets.symmetric(vertical: 6),
//       padding: const EdgeInsets.all(13),
//       decoration: BoxDecoration(
//         color: message.isUser
//             ? Colors.blue.shade700
//             : Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Text(
//         displayContent,
//         style: TextStyle(
//           color: message.isUser ? Colors.white : Colors.black87,
//           height: 1.4,
//         ),
//       ),
//     ),
//   );
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text('Medivo AI'),
//             Text(
//               'Health Assistant',
//               style: TextStyle(fontSize: 12),
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             tooltip: 'Clear chat',
//             onPressed: () {
//               context.read<AiBloc>().add(const ClearAiChat());
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: BlocConsumer<AiBloc, AiState>(
//               listener: (context, state) {
//                 if (state is AiLoaded || state is AiLoading) {
//                   _scrollToBottom();
//                 }
//               },
//               builder: (context, state) {
//                 List<AiMessage> messages = [];

//                 if (state is AiLoading) {
//                   messages = state.messages;
//                 } else if (state is AiLoaded) {
//                   messages = state.messages;
//                 } else if (state is AiError) {
//                   messages = state.messages;
//                 }

//                 return ListView(
//                   controller: _scrollController,
//                   padding: const EdgeInsets.all(16),
//                   children: [
//                     if (messages.isEmpty)
//                       const Padding(
//                         padding: EdgeInsets.all(24),
//                         child: Text(
//                           'Hello! I am Medivo AI. Tell me about your symptoms, and I will help you understand your next steps.',
//                           textAlign: TextAlign.center,
//                         ),
//                       ),

//                     ...messages.map(_messageBubble),

//                     if (state is AiLoading)
//                       const Padding(
//                         padding: EdgeInsets.all(12),
//                         child: Align(
//                           alignment: Alignment.centerLeft,
//                           child: CircularProgressIndicator(),
//                         ),
//                       ),

//                    if (state is AiLoaded &&
//     !state.emergency &&
//     state.suggestedSpecialty != null &&
//     state.suggestedSpecialty != 'None')
//   Card(
//     margin: const EdgeInsets.symmetric(vertical: 12),
//     child: Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Row(
//             children: [
//               Icon(Icons.medical_services, color: Colors.blue),
//               SizedBox(width: 8),
//               Text(
//                 'Suggested specialty',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 8),

//           Text(
//             state.suggestedSpecialty!,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),

//           const SizedBox(height: 12),

//           if (state.departmentAvailable == true &&
//               state.doctorsAvailable == true) ...[
//             const Text(
//               'Doctors are available in this department.',
//             ),
//             const SizedBox(height: 12),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => DoctorsListScreen(
//                         departmentName: state.suggestedSpecialty!,
//                       ),
//                     ),
//                   );
//                 },
//                 icon: const Icon(Icons.search),
//                 label: const Text('Find Doctors'),
//               ),
//             ),
//           ] else if (state.departmentAvailable == false) ...[
//             const Text(
//               'This department is not currently available in Medivo.',
//             ),
//           ] else if (state.departmentAvailable == true &&
//               state.doctorsAvailable == false) ...[
//             const Text(
//               'This department is available, but currently has no approved doctors.',
//             ),
//           ] else ...[
//             const Text(
//               'We could not check doctor availability right now. Please try again later.',
//             ),
//           ],
//         ],
//       ),
//     ),
//   ),

//                     if (state is AiLoaded && state.emergency)
//                       const Card(
//                         color: Colors.redAccent,
//                         child: Padding(
//                           padding: EdgeInsets.all(12),
//                           child: Text(
//                             'Seek emergency medical attention immediately.',
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       ),

//                     if (state is AiError)
//                       Text(
//                         state.message,
//                         style: const TextStyle(color: Colors.red),
//                       ),
//                   ],
//                 );
//               },
//             ),
//           ),

//           SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: _controller,
//                       maxLength: 2000,
//                       textInputAction: TextInputAction.send,
//                       onSubmitted: (_) => _sendMessage(),
//                       decoration: InputDecoration(
//                         hintText: 'Describe your symptoms...',
//                         counterText: '',
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(24),
//                         ),
//                         contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 12,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   IconButton.filled(
//                     onPressed: _sendMessage,
//                     icon: const Icon(Icons.send),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/entities/ai_message.dart';
import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_bloc.dart';
import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_event.dart';
import 'package:user_app/user/presentation/bloc/ai_symptom_checker/ai_state.dart';
import 'package:user_app/user/presentation/screens/doctors_list_screen.dart';

// ─────────────────────────────────────────────
// Design tokens (matched to the Medivo splash)
// ─────────────────────────────────────────────
class _C {
  static const primary = Color(0xFF00C8FF);
  static const primaryDeep = Color(0xFF0099CC);
  static const background = Color(0xFFF3F8FC);
  static const ink = Color(0xFF14283A);
  static const inkSoft = Color(0xFF6B7C8C);

  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDeep],
  );
}

class AiSymptomCheckerScreen extends StatefulWidget {
  const AiSymptomCheckerScreen({super.key});

  @override
  State<AiSymptomCheckerScreen> createState() => _AiSymptomCheckerScreenState();
}

class _AiSymptomCheckerScreenState extends State<AiSymptomCheckerScreen> {

  bool _isNearBottom = true;

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _sendMessage() {
    final message = _controller.text.trim();

    if (message.isEmpty) return;

    context.read<AiBloc>().add(SendAiMessage(message));
    _controller.clear();
  }
void _scrollToBottom() {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted || !_scrollController.hasClients) return;

    if (!_isNearBottom) return;

    _scrollController.jumpTo(
      _scrollController.position.maxScrollExtent,
    );
  });
}
@override
void initState() {
  super.initState();

  _scrollController.addListener(() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    _isNearBottom =
        position.maxScrollExtent - position.pixels < 100;
  });
}
  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ───────────── Small UI helpers ─────────────

  Widget _aiAvatar({double size = 32}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: _C.brandGradient,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: _C.primary.withOpacity(0.35),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(Icons.auto_awesome_rounded,
          color: Colors.white, size: size * 0.5),
    );
  }

  Widget _messageBubble(AiMessage message) {
 final displayContent = message.isUser
    ? message.content
    : message.content
        .replaceAll(
          RegExp(
            r'^\s*\*{0,2}Specialty:\s*.+?\*{0,2}\s*$',
            multiLine: true,
            caseSensitive: false,
          ),
          '',
        )
        .replaceAll('*', '')
        .trim();

    final maxWidth = MediaQuery.of(context).size.width * 0.74;

    if (message.isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          constraints: BoxConstraints(maxWidth: maxWidth),
          margin: const EdgeInsets.only(top: 6, bottom: 6, left: 40),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            gradient: _C.brandGradient,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(5),
            ),
            boxShadow: [
              BoxShadow(
                color: _C.primaryDeep.withOpacity(0.28),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Text(
            displayContent,
            style: const TextStyle(
              color: Colors.white,
              height: 1.45,
              fontSize: 15,
            ),
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _aiAvatar(),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              constraints: BoxConstraints(maxWidth: maxWidth),
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(5),
                  bottomRight: Radius.circular(20),
                ),
                border: Border.all(color: const Color(0xFFE3EEF5)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0A3A5A).withOpacity(0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Text(
                displayContent,
                style: const TextStyle(
                  color: _C.ink,
                  height: 1.5,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _welcome() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 28, 6, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Small status pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _C.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: _C.primary.withOpacity(0.25)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Color(0xFF14C98B),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'AI HEALTH ASSISTANT',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: _C.primaryDeep,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Headline
          const Text(
            'Hello! I am',
            style: TextStyle(
              fontSize: 34,
              height: 1.1,
              fontWeight: FontWeight.w800,
              color: _C.ink,
              letterSpacing: -0.5,
            ),
          ),
          ShaderMask(
            shaderCallback: (rect) =>
                _C.brandGradient.createShader(rect),
            child: const Text(
              'Medivo AI.',
              style: TextStyle(
                fontSize: 34,
                height: 1.15,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Tell me about your symptoms, and I will help you understand your next steps.',
            style: TextStyle(
              fontSize: 15,
              height: 1.55,
              color: _C.inkSoft,
            ),
          ),
          const SizedBox(height: 28),

          _featureTile(
            Icons.chat_bubble_outline_rounded,
            'Describe how you feel',
            'Use your own words, no medical terms needed.',
          ),
          _featureTile(
            Icons.medical_services_outlined,
            'Get a specialty match',
            'See which type of doctor suits your symptoms.',
          ),
          _featureTile(
            Icons.person_search_rounded,
            'Find the right doctor',
            'Jump straight to available doctors in Medivo.',
          ),

          const SizedBox(height: 18),
          const Row(
            children: [
              Icon(Icons.shield_outlined, size: 15, color: _C.inkSoft),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Not a substitute for professional medical advice.',
                  style: TextStyle(fontSize: 12, color: _C.inkSoft),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _featureTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE3EEF5)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A3A5A).withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: _C.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: _C.primaryDeep, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _C.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.35,
                    color: _C.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _specialtyCard(AiLoaded state) {
    final hasDoctors =
        state.departmentAvailable == true && state.doctorsAvailable == true;

    String info;
    IconData infoIcon = Icons.info_outline_rounded;
    Color infoColor = _C.inkSoft;

    if (hasDoctors) {
      info = 'Doctors are available in this department.';
      infoIcon = Icons.check_circle_rounded;
      infoColor = const Color(0xFF14A37F);
    } else if (state.departmentAvailable == false) {
      info = 'This department is not currently available in Medivo.';
    } else if (state.departmentAvailable == true &&
        state.doctorsAvailable == false) {
      info =
          'This department is available, but currently has no approved doctors.';
    } else {
      info =
          'We could not check doctor availability right now. Please try again later.';
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFD6EEF8)),
        boxShadow: [
          BoxShadow(
            color: _C.primary.withOpacity(0.15),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _C.primary.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.medical_services_rounded,
                    color: _C.primaryDeep, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'Suggested specialty',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: _C.inkSoft,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            state.suggestedSpecialty!,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: _C.ink,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(infoIcon, size: 18, color: infoColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  info,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: _C.inkSoft,
                  ),
                ),
              ),
            ],
          ),
          if (hasDoctors) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: _C.brandGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: _C.primaryDeep.withOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DoctorsListScreen(
                        departmentName: state.suggestedSpecialty!,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.search_rounded),
                label: const Text(
                  'Find Doctors',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _emergencyCard() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF5F6D), Color(0xFFE5303F)],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE5303F).withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Colors.white, size: 30),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Seek emergency medical attention immediately.',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 15,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorText(String message) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEEF0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFFCDD2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: Colors.red, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputBar() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF0A3A5A).withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                maxLength: 2000,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                style: const TextStyle(color: _C.ink, fontSize: 15),
                decoration: InputDecoration(
                  hintText: 'Describe your symptoms...',
                  hintStyle: const TextStyle(color: _C.inkSoft),
                  counterText: '',
                  filled: true,
                  fillColor: _C.background,
                  prefixIcon: const Icon(Icons.healing_rounded,
                      color: _C.primaryDeep, size: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                    borderSide: const BorderSide(color: _C.primary, width: 1.4),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              decoration: BoxDecoration(
                gradient: _C.brandGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _C.primary.withOpacity(0.45),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: _sendMessage,
                icon: const Icon(Icons.send_rounded, color: Colors.white),
                padding: const EdgeInsets.all(14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _appBar() {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      iconTheme: const IconThemeData(color: Colors.white),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_C.primary, _C.primaryDeep],
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
        ),
      ),
      titleSpacing: 0,
      title: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  blurRadius: 12,
                ),
              ],
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                color: _C.primary, size: 20),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Medivo AI',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
              ),
              Text(
                'Health Assistant',
                style: TextStyle(fontSize: 12, color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh_rounded),
          tooltip: 'Clear chat',
          onPressed: () {
            context.read<AiBloc>().add(const ClearAiChat());
          },
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.background,
      appBar: _appBar(),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<AiBloc, AiState>(
           listener: (context, state) {
              if (state is AiLoaded ) {
                _scrollToBottom();
              }
            },


              builder: (context, state) {
                List<AiMessage> messages = [];

                if (state is AiLoading) {
                  messages = state.messages;
                } else if (state is AiLoaded) {
                  messages = state.messages;
                } else if (state is AiError) {
                  messages = state.messages;
                }

                return ListView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                  children: [
                    if (messages.isEmpty) _welcome(),

                    ...messages.map(_messageBubble),

                    if (state is AiLoading) const _TypingIndicator(),

                    if (state is AiLoaded &&
                        !state.emergency &&
                        state.suggestedSpecialty != null &&
                        state.suggestedSpecialty != 'None')
                      _specialtyCard(state),

                    if (state is AiLoaded && state.emergency) _emergencyCard(),

                    if (state is AiError) _errorText(state.message),
                  ],
                );
              },
            ),
          ),

          _inputBar(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Animated "AI is typing" dots (replaces spinner)
// ─────────────────────────────────────────────
class _TypingIndicator extends StatefulWidget {
  const _TypingIndicator();

  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();


  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  double _dotScale(int index) {
    final t = (_anim.value - index * 0.15) % 1.0;
    if (t < 0.5) {
      return 0.6 + 0.4 * (1 - (t - 0.25).abs() * 4).clamp(0.0, 1.0);
    }
    return 0.6;
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: _C.brandGradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _C.primary.withOpacity(0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(5),
                  bottomRight: Radius.circular(20),
                ),
                border: Border.all(color: const Color(0xFFE3EEF5)),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0A3A5A).withOpacity(0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: AnimatedBuilder(
                animation: _anim,
                builder: (_, __) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(3, (i) {
                      return Padding(
                        padding: EdgeInsets.only(right: i == 2 ? 0 : 5),
                        child: Transform.scale(
                          scale: _dotScale(i),
                          child: Container(
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                              color: _C.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
