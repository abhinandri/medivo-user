// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';

// // import '../bloc/chat/chat_bloc.dart';
// // import '../bloc/chat/chat_state.dart';
// // import '../widgets/chat_message_input.dart';

// // class ChatScreen extends StatelessWidget {
// //   final String chatId;
// //   final String userId;
// //   final String doctorId;
// //   final String doctorName;

// //   const ChatScreen({
// //     super.key,
// //     required this.chatId,
// //     required this.userId,
// //     required this.doctorId,
// //     required this.doctorName,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(centerTitle: true,
// //         title: Text(doctorName),
// //       ),
// //       body: Column(
// //         children: [
// //           // Messages
// //           Expanded(
// //             child: BlocBuilder<ChatBloc, ChatState>(
// //               builder: (context, state) {
// //                 // Loading
// //                 if (state.isLoading) {
// //                   return const Center(
// //                     child: CircularProgressIndicator(),
// //                   );
// //                 }

// //                 // Error
// //                 if (state.errorMessage != null) {
// //                   return Center(
// //                     child: Text(
// //                       state.errorMessage!,
// //                     ),
// //                   );
// //                 }

// //                 // Empty chat
// //                 if (state.messages.isEmpty) {
// //                   return const Center(
// //                     child: Text(
// //                       'No messages yet',
// //                     ),
// //                   );
// //                 }

// //                 // Messages list
// //                 return ListView.builder(
// //                   padding: const EdgeInsets.all(12),
// //                   itemCount: state.messages.length,
// //                   itemBuilder: (context, index) {
// //                     final message = state.messages[index];

// //                     final isMe =
// //                         message.senderId == userId;

// //                     return Align(
// //                       alignment: isMe
// //                           ? Alignment.centerRight
// //                           : Alignment.centerLeft,
// //                       child: Container(
// //                         margin: const EdgeInsets.only(
// //                           bottom: 8,
// //                         ),
// //                         padding: const EdgeInsets.symmetric(
// //                           horizontal: 14,
// //                           vertical: 10,
// //                         ),
// //                         decoration: BoxDecoration(
// //                           color: isMe
// //                               ? Colors.blue
// //                               : Colors.grey.shade300,
// //                           borderRadius: BorderRadius.circular(16),
// //                         ),
// //                         child: Text(
// //                           message.message,
// //                           style: TextStyle(
// //                             color: isMe
// //                                 ? Colors.white
// //                                 : Colors.black,
// //                           ),
// //                         ),
// //                       ),
// //                     );
// //                   },
// //                 );
// //               },
// //             ),
// //           ),

// //           // Message input
// //           ChatMessageInput(
// //             chatId: chatId,
// //             userId: userId,
// //             doctorId: doctorId,
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// // da1a5114447e489abb362c9896c7de61
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../bloc/chat/chat_bloc.dart';
// import '../bloc/chat/chat_state.dart';
// import '../widgets/chat_message_input.dart';

// class ChatScreen extends StatefulWidget {
//   final String chatId;
//   final String userId;
//   final String doctorId;
//   final String doctorName;

//   const ChatScreen({
//     super.key,
//     required this.chatId,
//     required this.userId,
//     required this.doctorId,
//     required this.doctorName,
//   });

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   final ScrollController _scrollController = ScrollController();

//   void _scrollToBottom() {
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _scrollController.animateTo(
//         _scrollController.position.maxScrollExtent,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(centerTitle: true, title: Text(widget.doctorName)),
//       body: Column(
//         children: [
//           Expanded(
//             child: BlocListener<ChatBloc, ChatState>(
//               listener: (context, state) {
//                 if (!state.isLoading && state.messages.isNotEmpty) {
//                   _scrollToBottom();
//                 }
//               },
//               child: BlocBuilder<ChatBloc, ChatState>(
//                 builder: (context, state) {
//                   if (state.isLoading) {
//                     return const Center(child: CircularProgressIndicator());
//                   }

//                   if (state.errorMessage != null) {
//                     return Center(child: Text(state.errorMessage!));
//                   }

//                   if (state.messages.isEmpty) {
//                     return const Center(child: Text('No messages yet'));
//                   }

//                   return ListView.builder(
//                     controller: _scrollController,
//                     padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
//                     itemCount: state.messages.length,
//                     itemBuilder: (context, index) {
//                       final message = state.messages[index];

//                       final isMe = message.senderId == widget.userId;

//                       final bool showDateSeparator =
//                           index == 0 ||
//                           !_isSameDay(
//                             state.messages[index - 1].createdAt,
//                             message.createdAt,
//                           );

//                       return Column(
//                         children: [
//                           if (showDateSeparator)
//                             _DateSeparator(date: message.createdAt),
//                           _MessageBubble(
//                             message: message.message,
//                             createdAt: message.createdAt,
//                             isMe: isMe,
//                           ),
//                         ],
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ),

//           ChatMessageInput(
//             chatId: widget.chatId,
//             userId: widget.userId,
//             doctorId: widget.doctorId,
//           ),
//         ],
//       ),
//     );
//   }

//   bool _isSameDay(DateTime first, DateTime second) {
//     return first.year == second.year &&
//         first.month == second.month &&
//         first.day == second.day;
//   }
// }

// class _MessageBubble extends StatelessWidget {
//   final String message;
//   final DateTime createdAt;
//   final bool isMe;

//   const _MessageBubble({
//     required this.message,
//     required this.createdAt,
//     required this.isMe,
//   });

//   String _formatTime(DateTime dateTime) {
//     final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;

//     final minute = dateTime.minute.toString().padLeft(2, '0');

//     final period = dateTime.hour >= 12 ? 'PM' : 'AM';

//     return '$hour:$minute $period';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
//       child: Container(
//         constraints: BoxConstraints(
//           maxWidth: MediaQuery.of(context).size.width * 0.78,
//         ),
//         margin: const EdgeInsets.only(bottom: 8),
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//         decoration: BoxDecoration(
//           color: isMe
//               ? Theme.of(context).colorScheme.primary
//               : Colors.grey.shade200,
//           borderRadius: BorderRadius.only(
//             topLeft: const Radius.circular(18),
//             topRight: const Radius.circular(18),
//             bottomLeft: Radius.circular(isMe ? 18 : 4),
//             bottomRight: Radius.circular(isMe ? 4 : 18),
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 message,
//                 style: TextStyle(
//                   color: isMe ? Colors.white : Colors.black87,
//                   fontSize: 15,
//                   height: 1.35,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 4),

//             Text(
//               _formatTime(createdAt),
//               style: TextStyle(
//                 color: isMe ? Colors.white70 : Colors.black54,
//                 fontSize: 11,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _DateSeparator extends StatelessWidget {
//   final DateTime date;

//   const _DateSeparator({required this.date});

//   String _formatDate(DateTime date) {
//     final now = DateTime.now();

//     final today = DateTime(now.year, now.month, now.day);

//     final messageDate = DateTime(date.year, date.month, date.day);

//     final difference = today.difference(messageDate).inDays;

//     if (difference == 0) {
//       return 'Today';
//     }

//     if (difference == 1) {
//       return 'Yesterday';
//     }

//     const months = [
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec',
//     ];

//     return '${date.day} ${months[date.month - 1]} ${date.year}';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Center(
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           decoration: BoxDecoration(
//             color: Colors.grey.shade200,
//             borderRadius: BorderRadius.circular(14),
//           ),
//           child: Text(
//             _formatDate(date),
//             style: TextStyle(
//               color: Colors.grey.shade700,
//               fontSize: 12,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/chat/chat_bloc.dart';
import '../bloc/chat/chat_state.dart';
import '../widgets/chat_message_input.dart';

// ─── THEME (matches UserHomeScreen palette) ─────────────────────────
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String userId;
  final String doctorId;
  final String doctorName;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.userId,
    required this.doctorId,
    required this.doctorName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      extendBodyBehindAppBar: false,
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                // subtle vertical fade so the chat feels less flat
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_primaryLight, _bg],
                  stops: [0.0, 0.15],
                ),
              ),
              child: BlocListener<ChatBloc, ChatState>(
                listener: (context, state) {
                  if (!state.isLoading && state.messages.isNotEmpty) {
                    _scrollToBottom();
                  }
                },
                child: BlocBuilder<ChatBloc, ChatState>(
                  builder: (context, state) {
                    if (state.isLoading) {
                      return _buildLoading();
                    }

                    if (state.errorMessage != null) {
                      return _buildError(state.errorMessage!);
                    }

                    if (state.messages.isEmpty) {
                      return _buildEmpty();
                    }

                    return ListView.builder(
                      controller: _scrollController,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(14, 18, 14, 18),
                      itemCount: state.messages.length,
                      itemBuilder: (context, index) {
                        final message = state.messages[index];
                        final isMe = message.senderId == widget.userId;

                        final bool showDateSeparator =
                            index == 0 ||
                            !_isSameDay(
                              state.messages[index - 1].createdAt,
                              message.createdAt,
                            );

                        return Column(
                          children: [
                            if (showDateSeparator)
                              _DateSeparator(date: message.createdAt),
                            _MessageBubble(
                              message: message.message,
                              createdAt: message.createdAt,
                              isMe: isMe,
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          // Input bar container — visual wrapper only, widget untouched.
          Container(
            decoration: BoxDecoration(
              color: _white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: ChatMessageInput(
                chatId: widget.chatId,
                userId: widget.userId,
                doctorId: widget.doctorId,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  APP BAR
  // ════════════════════════════════════════
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(78),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_primary, _primaryDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x330090C8),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 4, 16, 10),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white, size: 18),
                ),
                Stack(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.22),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                      child: const Icon(
                        Icons.medical_services_outlined,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3DDC84),
                          shape: BoxShape.circle,
                          border: Border.all(color: _primaryDark, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.doctorName,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Active now',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                _circleIconBtn(Icons.videocam_outlined),
                const SizedBox(width: 8),
                _circleIconBtn(Icons.call_outlined),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _circleIconBtn(IconData icon) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 18),
    );
  }

  // ════════════════════════════════════════
  //  LOADING / ERROR / EMPTY STATES
  // ════════════════════════════════════════
  Widget _buildLoading() {
    return const Center(
      child: SizedBox(
        width: 34,
        height: 34,
        child: CircularProgressIndicator(
          strokeWidth: 3,
          valueColor: AlwaysStoppedAnimation<Color>(_primary),
        ),
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: Colors.redAccent,
                size: 30,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _textMid,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: const BoxDecoration(
              color: _primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.chat_bubble_outline_rounded,
              color: _primary,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'No messages yet',
            style: TextStyle(
              color: _textDark,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Say hello and start the conversation',
            style: TextStyle(color: _textLight, fontSize: 12.5),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }
}

// ════════════════════════════════════════════════════════════════════
//  MESSAGE BUBBLE
// ════════════════════════════════════════════════════════════════════
class _MessageBubble extends StatelessWidget {
  final String message;
  final DateTime createdAt;
  final bool isMe;

  const _MessageBubble({
    required this.message,
    required this.createdAt,
    required this.isMe,
  });

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.76,
        ),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
        decoration: BoxDecoration(
          gradient: isMe
              ? const LinearGradient(
                  colors: [_primary, _primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isMe ? null : _white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isMe ? 20 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 20),
          ),
          boxShadow: [
            BoxShadow(
              color: isMe
                  ? _primary.withOpacity(0.25)
                  : Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          border: isMe ? null : Border.all(color: _divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                message,
                style: TextStyle(
                  color: isMe ? Colors.white : _textDark,
                  fontSize: 14.5,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _formatTime(createdAt),
                  style: TextStyle(
                    color: isMe ? Colors.white70 : _textLight,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.done_all_rounded,
                    size: 13,
                    color: Colors.white70,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════
//  DATE SEPARATOR
// ════════════════════════════════════════════════════════════════════
class _DateSeparator extends StatelessWidget {
  final DateTime date;

  const _DateSeparator({required this.date});

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(date.year, date.month, date.day);
    final difference = today.difference(messageDate).inDays;

    if (difference == 0) return 'Today';
    if (difference == 1) return 'Yesterday';

    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: _white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(color: _divider),
          ),
          child: Text(
            _formatDate(date),
            style: const TextStyle(
              color: _textMid,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}