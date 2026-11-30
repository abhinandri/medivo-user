
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:user_app/user/domain/usecases/get_message.dart';
// import 'package:user_app/user/domain/usecases/send_message.dart';
// import 'package:user_app/user/presentation/bloc/chat/chat_bloc.dart';
// import 'package:user_app/user/presentation/bloc/chat/chat_event.dart';
// import 'package:user_app/user/presentation/screens/chat_screen.dart';

// class ChatlistScreen extends StatelessWidget {
//   const ChatlistScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final userId = FirebaseAuth.instance.currentUser?.uid;

//     if (userId == null) {
//       return const Scaffold(
//         body: Center(child: Text('Please log in to view your chats.')),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Chats'),
//         centerTitle: true,
//       ),
//       body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
//         stream: FirebaseFirestore.instance
//             .collection('chats')
//             .where('userId', isEqualTo: userId)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.hasError) {
//             return const Center(child: Text('Unable to load chats.'));
//           }

//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final chats = snapshot.data?.docs ?? [];

//           if (chats.isEmpty) {
//             return const Center(
//               child: Text('No conversations yet.'),
//             );
//           }

//           chats.sort((a, b) {
//             final aTime = a.data()['lastMessageAt'];
//             final bTime = b.data()['lastMessageAt'];

//             final aDate = aTime is Timestamp
//                 ? aTime.toDate()
//                 : DateTime.fromMillisecondsSinceEpoch(0);
//             final bDate = bTime is Timestamp
//                 ? bTime.toDate()
//                 : DateTime.fromMillisecondsSinceEpoch(0);

//             return bDate.compareTo(aDate);
//           });

//           return ListView.separated(
//             itemCount: chats.length,
//             separatorBuilder: (_, __) => const Divider(height: 1),
//             itemBuilder: (context, index) {
//               final chatDoc = chats[index];
//               final chat = chatDoc.data();
//               final doctorId = chat['doctorId']?.toString() ?? '';
//               final lastMessage = chat['lastMessage']?.toString() ?? '';
//               final lastMessageAt = chat['lastMessageAt'];

//               return FutureBuilder<
//                   DocumentSnapshot<Map<String, dynamic>>>(
//                 future: FirebaseFirestore.instance
//                     .collection('doctors')
//                     .doc(doctorId)
//                     .get(),
//                 builder: (context, doctorSnapshot) {
//                   final doctor = doctorSnapshot.data?.data();
//                   final doctorName =
//                       doctor?['name']?.toString() ?? 'Doctor';
//                   final imageUrl =
//                       doctor?['profileImageUrl']?.toString() ?? '';

//                   return ListTile(
//                     leading: CircleAvatar(
//                       backgroundImage: imageUrl.isNotEmpty
//                           ? NetworkImage(imageUrl)
//                           : null,
//                       child: imageUrl.isEmpty
//                           ? const Icon(Icons.person)
//                           : null,
//                     ),
//                     title: Text(
//                       doctorName,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     subtitle: Text(
//                       lastMessage.isEmpty
//                           ? 'Start a conversation'
//                           : lastMessage,
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     trailing: Text(
//                       lastMessageAt is Timestamp
//                           ? TimeOfDay.fromDateTime(
//                               lastMessageAt.toDate(),
//                             ).format(context)
//                           : '',
//                       style: const TextStyle(fontSize: 12),
//                     ),
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (routeContext) => BlocProvider(
//                             create: (blocContext) => ChatBloc(
//                               sendMessage:
//                                   blocContext.read<SendMessage>(),
//                               getMessages:
//                                   blocContext.read<GetMessages>(),
//                             )..add(
//                                 FetchMessagesEvent(
//                                   chatId: chatDoc.id,
//                                 ),
//                               ),
//                             child: ChatScreen(
//                               chatId: chatDoc.id,
//                               userId: userId,
//                               doctorId: doctorId,
//                               doctorName: doctorName,
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   );
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:user_app/user/domain/usecases/get_message.dart';
import 'package:user_app/user/domain/usecases/send_message.dart';
import 'package:user_app/user/presentation/bloc/chat/chat_bloc.dart';
import 'package:user_app/user/presentation/bloc/chat/chat_event.dart';
import 'package:user_app/user/presentation/screens/chat_screen.dart';

// ─── THEME (same palette as home / profile screens) ──────────────────
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);

class ChatlistScreen extends StatelessWidget {
  const ChatlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      return Scaffold(
        backgroundColor: _bg,
        body: Column(
          children: [
            _header(context),
            const Expanded(
              child: _StateMessage(
                icon: Icons.lock_outline_rounded,
                title: 'Please log in',
                subtitle: 'Please log in to view your chats.',
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: _bg,
      body: Column(
        children: [
          _header(context),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('chats')
                  .where('userId', isEqualTo: userId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const _StateMessage(
                    icon: Icons.error_outline_rounded,
                    title: 'Something went wrong',
                    subtitle: 'Unable to load chats.',
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: _primary),
                  );
                }

                final chats = snapshot.data?.docs ?? [];

                if (chats.isEmpty) {
                  return const _StateMessage(
                    icon: Icons.chat_bubble_outline_rounded,
                    title: 'No conversations yet',
                    subtitle: 'No conversations yet.',
                  );
                }

                chats.sort((a, b) {
                  final aTime = a.data()['lastMessageAt'];
                  final bTime = b.data()['lastMessageAt'];

                  final aDate = aTime is Timestamp
                      ? aTime.toDate()
                      : DateTime.fromMillisecondsSinceEpoch(0);
                  final bDate = bTime is Timestamp
                      ? bTime.toDate()
                      : DateTime.fromMillisecondsSinceEpoch(0);

                  return bDate.compareTo(aDate);
                });

                return ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                  itemCount: chats.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final chatDoc = chats[index];
                    final chat = chatDoc.data();
                    final doctorId = chat['doctorId']?.toString() ?? '';
                    final lastMessage = chat['lastMessage']?.toString() ?? '';
                    final lastMessageAt = chat['lastMessageAt'];

                    return FutureBuilder<
                        DocumentSnapshot<Map<String, dynamic>>>(
                      future: FirebaseFirestore.instance
                          .collection('doctors')
                          .doc(doctorId)
                          .get(),
                      builder: (context, doctorSnapshot) {
                        final doctor = doctorSnapshot.data?.data();
                        final doctorName =
                            doctor?['name']?.toString() ?? 'Doctor';
                        final imageUrl =
                            doctor?['profileImageUrl']?.toString() ?? '';

                        return _ChatTile(
                          doctorName: doctorName,
                          imageUrl: imageUrl,
                          lastMessage: lastMessage,
                          time: lastMessageAt is Timestamp
                              ? TimeOfDay.fromDateTime(
                                  lastMessageAt.toDate(),
                                ).format(context)
                              : '',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (routeContext) => BlocProvider(
                                  create: (blocContext) => ChatBloc(
                                    sendMessage:
                                        blocContext.read<SendMessage>(),
                                    getMessages:
                                        blocContext.read<GetMessages>(),
                                  )..add(
                                      FetchMessagesEvent(
                                        chatId: chatDoc.id,
                                      ),
                                    ),
                                  child: ChatScreen(
                                    chatId: chatDoc.id,
                                    userId: userId,
                                    doctorId: doctorId,
                                    doctorName: doctorName,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ───────────── header ─────────────

  Widget _header(BuildContext context) {
    final canPop = Navigator.canPop(context);

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
      ),
      child: Stack(
        children: [
          Positioned(top: -50, right: -40, child: _glow(170, 0.10)),
          Positioned(bottom: -60, left: -50, child: _glow(150, 0.08)),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(canPop ? 16 : 22, 14, 20, 28),
              child: Row(
                children: [
                  if (canPop) ...[
                    GestureDetector(
                      onTap: () => Navigator.maybePop(context),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(13),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.35),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                  ],
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Messages',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Your conversations with doctors',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.35),
                      ),
                    ),
                    child: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _glow(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════
//  CHAT TILE
// ═════════════════════════════════════════════════════════════════════
class _ChatTile extends StatelessWidget {
  final String doctorName;
  final String imageUrl;
  final String lastMessage;
  final String time;
  final VoidCallback onTap;

  const _ChatTile({
    required this.doctorName,
    required this.imageUrl,
    required this.lastMessage,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl.isNotEmpty;
    final hasMessage = lastMessage.isNotEmpty;
    final initial = doctorName.isNotEmpty ? doctorName[0].toUpperCase() : 'D';

    return Container(
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Avatar with soft ring
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [_primary, _primaryDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: _white,
                    ),
                    child: CircleAvatar(
                      radius: 25,
                      backgroundColor: _primaryLight,
                      backgroundImage:
                          hasImage ? NetworkImage(imageUrl) : null,
                      child: hasImage
                          ? null
                          : Text(
                              initial,
                              style: const TextStyle(
                                color: _primaryDark,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // Name + last message
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctorName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _textDark,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        hasMessage ? lastMessage : 'Start a conversation',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: hasMessage ? _textMid : _primaryDark,
                          fontSize: 13,
                          fontWeight:
                              hasMessage ? FontWeight.w400 : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),

                // Time
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      time,
                      style: const TextStyle(
                        color: _textLight,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: _bg,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.chevron_right_rounded,
                        color: _textLight,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════
//  EMPTY / ERROR STATE
// ═════════════════════════════════════════════════════════════════════
class _StateMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _StateMessage({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(
                color: _primaryLight,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: _primary, size: 38),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _textDark,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _textLight,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}