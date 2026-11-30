
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/core/utils/date_utils.dart';
import 'package:user_app/user/core/utils/time_utils.dart';
import 'package:user_app/user/domain/entities/appointment_entity.dart';
import 'package:user_app/user/domain/usecases/get_message.dart';
import 'package:user_app/user/domain/usecases/send_message.dart';
import 'package:user_app/user/presentation/bloc/appointment_bloc.dart';
import 'package:user_app/user/presentation/bloc/appointment_event.dart';
import 'package:user_app/user/presentation/bloc/chat/chat_bloc.dart';
import 'package:user_app/user/presentation/bloc/chat/chat_event.dart';
import 'package:user_app/user/presentation/screens/audio_call_screen.dart';
import 'package:user_app/user/presentation/screens/chat_screen.dart';
import 'package:user_app/user/presentation/screens/prescription_screen.dart';
import 'package:user_app/user/presentation/screens/video_call_screen.dart';

// ─── THEME (matches Home / Doctor Details / Booking / Appointment Card) ───
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);

class AppointmentDetailsScreen extends StatelessWidget {
  final AppointmentEntity appointment;

  const AppointmentDetailsScreen({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _appBar(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _heroCard(),
                    const SizedBox(height: 22),
                    _sectionTitle('Status'),
                    const SizedBox(height: 14),
                    _statusTimeline(),
                    const SizedBox(height: 26),
                    _sectionTitle('Appointment Details'),
                    const SizedBox(height: 14),
                    _detailsCard(),
                    const SizedBox(height: 22),
                    _reminderNote(),
                  ],
                ),
              ),
            ),
            _bottomActionBar(context),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  APP BAR
  // ════════════════════════════════════════
  Widget _appBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: _textDark,
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Appointment Details',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          // Container(
          //   width: 42,
          //   height: 42,
          //   decoration: BoxDecoration(
          //     color: _white,
          //     borderRadius: BorderRadius.circular(14),
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withOpacity(0.05),
          //         blurRadius: 10,
          //         offset: const Offset(0, 3),
          //       ),
          //     ],
          //   ),
          //   child: const Icon(
          //     Icons.more_horiz_rounded,
          //     size: 20,
          //     color: _textMid,
          //   ),
          // ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  HERO CARD (gradient, doctor info, status)
  // ════════════════════════════════════════
  Widget _heroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: _primary.withOpacity(0.32),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.22),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.55),
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: appointment.doctorImage.isNotEmpty
                      ? Image.network(
                          appointment.doctorImage,
                          fit: BoxFit.cover,
                          width: 68,
                          height: 68,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 32,
                          ),
                        )
                      : const Icon(Icons.person, color: Colors.white, size: 32),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.doctorName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        appointment.specialization,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _statusPill(appointment.status),
            ],
          ),
          const SizedBox(height: 22),
          Container(height: 1, color: Colors.white.withOpacity(0.2)),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _heroInfoTile(
                  Icons.calendar_today_outlined,
                  'Date',
                  DateFormatter.formatDate(appointment.date),
                ),
              ),
              Container(
                width: 1,
                height: 34,
                color: Colors.white.withOpacity(0.2),
              ),
              Expanded(
                child: _heroInfoTile(
                  Icons.access_time_rounded,
                  'Time',
                  formatToAmPm(appointment.time),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heroInfoTile(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white70, size: 14),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _statusPill(String status) {
    final s = _statusMeta(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.22),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: s.color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            s.label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  STATUS TIMELINE
  // ════════════════════════════════════════
Widget _statusTimeline() {
  final status = appointment.status.toLowerCase();

  final steps = [
    'Booked',
    'Doctor Approval',
    'Appointment',
  ];

  final isPending = status == 'pending';
  final isConfirmed =
      status == 'confirmed' || status == 'accepted';
  final isRejected = status == 'rejected';
  final isCancelled = status == 'cancelled';
  final isCompleted = status == 'completed';

  final activeIndex = isPending
      ? 1
      : (isConfirmed || isRejected || isCancelled || isCompleted)
          ? 2
          : 0;

  final finalLabel = isRejected
      ? 'Rejected'
      : isCancelled
          ? 'Cancelled'
          : isCompleted
              ? 'Completed'
              : isConfirmed
                  ? 'Confirmed'
                  : 'Awaiting';

  final displaySteps = [
    steps[0],
    steps[1],
    finalLabel,
  ];

  final statusColor = _statusMeta(status).color;

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
    decoration: BoxDecoration(
      color: _white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: _primaryDark.withOpacity(0.06),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
    ),
    child: Row(
      children: List.generate(displaySteps.length * 2 - 1, (i) {
        if (i.isOdd) {
          final completed = (i - 1) ~/ 2 < activeIndex;

          return Expanded(
            child: Container(
              height: 3,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              color: completed ? statusColor : _divider,
            ),
          );
        }

        final index = i ~/ 2;
        final isDone = index < activeIndex;
        final isActive = index == activeIndex;

        final color = (isDone || isActive)
            ? statusColor
            : _textLight;

        return Column(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
              ),
              child: Icon(
                isDone
                    ? Icons.check_rounded
                    : Icons.circle_outlined,
                size: 16,
                color: color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              displaySteps[index],
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        );
      }),
    ),
  );
}

  // ════════════════════════════════════════
  //  DETAILS CARD
  // ════════════════════════════════════════
  Widget _detailsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: _primaryDark.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          _detailRow(
            Icons.medical_services_outlined,
            'Specialization',
            appointment.specialization,
          ),
          _divRow(),
          _detailRow(
            Icons.calendar_today_outlined,
            'Date',
            DateFormatter.formatDate(appointment.date),
          ),
          _divRow(),
          _detailRow(
            Icons.access_time_rounded,
            'Time',
            formatToAmPm(appointment.time),
          ),
          _divRow(),
          _detailRow(
            Icons.confirmation_number_outlined,
            'Appointment ID',
            appointment.appointmentId,
          ),
          _divRow(),
          _detailRow(
            Icons.verified_outlined,
            'Status',
            _statusMeta(appointment.status).label,
            valueColor: _statusMeta(appointment.status).color,
          ),

          if (appointment.refundStatus.toLowerCase() != 'not_required')
  ...[
    _divRow(),
    _detailRow(
      Icons.currency_exchange_rounded,
      'Refund Status',
      _refundStatusLabel(appointment.refundStatus),
      valueColor: _refundStatusColor(appointment.refundStatus),
    ),
  ],

        ],
      ),
    );
  }

  String _refundStatusLabel(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return 'Refund Pending';
    case 'processed':
      return 'Refund Processed';
    case 'failed':
      return 'Refund Failed';
    case 'not_required':
      return 'Not Required';
    default:
      return 'Status Unavailable';
  }
}

Color _refundStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return Colors.orange;
    case 'processed':
      return Colors.green;
    case 'failed':
      return Colors.redAccent;
    default:
      return _textMid;
  }
}

  Widget _divRow() => const Padding(
    padding: EdgeInsets.symmetric(vertical: 14),
    child: Divider(height: 1, color: _divider),
  );

  Widget _detailRow(
    IconData icon,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _primaryLight,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: _primaryDark, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              color: _textMid,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 12,),
        Expanded(
          flex: 3,
          child: Text(
            maxLines: 2,
            value,
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: valueColor ?? _textDark,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════
  //  REMINDER NOTE
  // ════════════════════════════════════════
  Widget _reminderNote() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _primaryLight,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: _primaryDark, size: 20),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Please arrive 10 minutes early or join the call on time. You can reschedule up to 2 hours before.',
              style: TextStyle(
                color: _primaryDark,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: _textDark,
        fontSize: 16,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  // ════════════════════════════════════════
  //  BOTTOM ACTION BAR
  // ════════════════════════════════════════
  // Widget _bottomActionBar(BuildContext context) {
  //   final status = appointment.status.toLowerCase();
  //   final isCancelled = status == 'cancelled';
  //   final isCompleted = status == 'completed';

  //   return Container(
  //     padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
  //     decoration: BoxDecoration(
  //       color: _white,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.06),
  //           blurRadius: 18,
  //           offset: const Offset(0, -4),
  //         ),
  //       ],
  //     ),
  //     child: SafeArea(
  //       top: false,
  //       child: isCancelled
  //           ? _primaryButton(
  //               label: 'Book Again',
  //               icon: Icons.refresh_rounded,
  //               onTap: () {},
  //             )
  //           : isCompleted
  //               ? _primaryButton(
  //                   label: 'Book Follow-up',
  //                   icon: Icons.calendar_month_outlined,
  //                   onTap: () {},
  //                 )
  //               : Row(
  //                   children: [
  //                     Expanded(
  //                       child: GestureDetector(
  //                         onTap: () => _showCancelDialog(context),
  //                         child: Container(
  //                           padding: const EdgeInsets.symmetric(vertical: 16),
  //                           decoration: BoxDecoration(
  //                             color: Colors.red.withOpacity(0.06),
  //                             borderRadius: BorderRadius.circular(16),
  //                             border: Border.all(
  //                               color: Colors.red.withOpacity(0.2),
  //                             ),
  //                           ),
  //                           child: const Center(
  //                             child: Text(
  //                               'Cancel',
  //                               style: TextStyle(
  //                                 color: Colors.redAccent,
  //                                 fontWeight: FontWeight.w700,
  //                                 fontSize: 14.5,
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                     const SizedBox(width: 12),
  //                     Expanded(
  //                       flex: 2,
  //                       child: _primaryButton(
  //                         label: 'Join Call',
  //                         icon: Icons.videocam_rounded,
  //                         onTap: () {},
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //     ),
  //   );
  // }

Widget _bottomActionBar(BuildContext context) {
  final status = appointment.status.toLowerCase();

final canJoinCall =
    status == 'confirmed' || status == 'accepted';


  return Container(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
    decoration: BoxDecoration(
      color: _white,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 18,
          offset: const Offset(0, -4),
        ),
      ],
    ),

    child: SafeArea(
      top: false,

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          // Chat Button
          _primaryButton(
            label: 'Chat with Doctor',
            icon: Icons.chat_bubble_outline_rounded,

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider(
                    create: (context) =>
                        ChatBloc(
                          sendMessage:
                              context.read<SendMessage>(),

                          getMessages:
                              context.read<GetMessages>(),
                        )
                          ..add(
                            FetchMessagesEvent(
                              chatId:
                                  appointment.appointmentId,
                            ),
                          ),

                    child: ChatScreen(
                      chatId:
                          appointment.appointmentId,

                      userId:
                          appointment.userId,

                      doctorId:
                          appointment.doctorId,

                      doctorName:
                          appointment.doctorName,
                    ),
                  ),
                ),
              );

            },
          ),


          const SizedBox(height: 12),

_primaryButton(
  label: 'View Prescription',
  icon: Icons.description_outlined,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PrescriptionScreen(
          appointmentId: appointment.appointmentId,
        ),
      ),
    );
  },
),


          const SizedBox(height: 12),


          if (canJoinCall)

            Row(
              children: [

                Expanded(
                  child: _primaryButton(
                    label: 'Audio',
                    icon: Icons.phone_rounded,

                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AudioCallScreen(
                                appointmentId:
                                    appointment.appointmentId,
                              ),
                        ),
                      );

                    },
                  ),
                ),


                const SizedBox(width: 12),


                Expanded(
                  child: _primaryButton(
                    label: 'Video',
                    icon: Icons.videocam_rounded,

                    onTap: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              VideoCallScreen(
                                appointmentId:
                                    appointment.appointmentId,
                              ),
                        ),
                      );

                    },
                  ),
                ),

              ],
            ),



          // if (isCancelled)

          //   _primaryButton(
          //     label: 'Book Again',
          //     icon: Icons.refresh_rounded,
          //     onTap: () {},
          //   ),



          // if (isCompleted)

          //   _primaryButton(
          //     label: 'Book Follow-up',
          //     icon: Icons.calendar_month_outlined,
          //     onTap: () {},
          //   ),


        ],
      ),
    ),
  );
}
  // Widget _bottomActionBar(BuildContext context) {
  //   final status = appointment.status.toLowerCase();
  //   final isCancelled = status == 'cancelled';
  //   final isCompleted = status == 'completed';

  //   return Container(
  //     padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
  //     decoration: BoxDecoration(
  //       color: _white,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.06),
  //           blurRadius: 18,
  //           offset: const Offset(0, -4),
  //         ),
  //       ],
  //     ),
  //     child: SafeArea(
  //       top: false,
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           // Chat button
  //           _primaryButton(
  //             label: 'Chat with Doctor',
  //             icon: Icons.chat_bubble_outline_rounded,
  //             onTap: () {
  //               Navigator.push(
  //                 context,
  //                 MaterialPageRoute(
  //                   builder: (_) => BlocProvider(
  //                     create: (context) =>
  //                         ChatBloc(
  //                           sendMessage: context.read<SendMessage>(),
  //                           getMessages: context.read<GetMessages>(),
  //                         )..add(
  //                           FetchMessagesEvent(
  //                             chatId: appointment.appointmentId,
  //                           ),
  //                         ),
  //                     child: ChatScreen(
  //                       chatId: appointment.appointmentId,
  //                       userId: appointment.userId,
  //                       doctorId: appointment.doctorId,
  //                       doctorName: appointment.doctorName,
  //                     ),
  //                   ),
  //                 ),
  //               );
  //             },
  //             //             onTap: () {
  //             //               final chatId = appointment.appointmentId;

  //             //               Navigator.push(
  //             //                 context,
  //             //                 MaterialPageRoute(
  //             //                  builder: (_) {
  //             //                   final chatBloc = context.read<ChatBloc>();

  //             //                   chatBloc.add(
  //             //                     FetchMessagesEvent(
  //             //                       chatId: chatId,
  //             //                     ),
  //             //                   );

  //             //   return ChatScreen(
  //             //     chatId: chatId,
  //             //     userId: appointment.userId,
  //             //     doctorId: appointment.doctorId,
  //             //     doctorName: appointment.doctorName,
  //             //   );
  //             // },
  //             //                 ),
  //             //               );
  //             //             },
  //           ),

  //           const SizedBox(height: 12),

  //           // Existing appointment actions
  //           isCancelled
  //               ? _primaryButton(
  //                   label: 'Book Again',
  //                   icon: Icons.refresh_rounded,
  //                   onTap: () {},
  //                 )
  //               : isCompleted
  //               ? _primaryButton(
  //                   label: 'Book Follow-up',
  //                   icon: Icons.calendar_month_outlined,
  //                   onTap: () {},
  //                 )
  //               : Row(
  //                   children: [
  //                     Expanded(
  //                       child: GestureDetector(
  //                         onTap: () => _showCancelDialog(context),
  //                         child: Container(
  //                           padding: const EdgeInsets.symmetric(vertical: 16),
  //                           decoration: BoxDecoration(
  //                             color: Colors.red.withOpacity(0.06),
  //                             borderRadius: BorderRadius.circular(16),
  //                             border: Border.all(
  //                               color: Colors.red.withOpacity(0.2),
  //                             ),
  //                           ),
  //                           child: const Center(
  //                             child: Text(
  //                               'Cancel',
  //                               style: TextStyle(
  //                                 color: Colors.redAccent,
  //                                 fontWeight: FontWeight.w700,
  //                                 fontSize: 14.5,
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                     const SizedBox(width: 12),
  //                     Row(
  //                       children: [
  //                           Expanded(
  //     child: _primaryButton(
  //       label: 'Audio',
  //       icon: Icons.phone_rounded,
  //       onTap: () {

  //         Navigator.push(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) => AudioCallScreen(
  //               appointmentId: appointment.appointmentId,
  //             ),
  //           ),
  //         );

  //       },
  //     ),
  //   ),
  //                         Expanded(
  //                           flex: 2,
  //                           child: _primaryButton(
  //                             label: 'Join Call',
  //                             icon: Icons.videocam_rounded,
  //                             onTap: () {
  //                               Navigator.push(
  //                                 context,
  //                                 MaterialPageRoute(
  //                                   builder: (context) => VideoCallScreen(
  //                                       appointmentId: appointment.appointmentId
                          
                                                                      
  //                                   ),
  //                                 ),
  //                               );
  //                             },
  //                           ),
  //                         ),
  //                           const SizedBox(width: 12),


   
  //                       ],
  //                     ),
  //                     SizedBox(width: 20,),
  //                   ],
  //                 ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _primaryButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [_primary, _primaryDark],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _primary.withOpacity(0.3),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    final appointmentBloc = context.read<AppointmentBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          child: Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.event_busy_rounded,
                    color: Colors.redAccent,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Cancel Appointment?',
                  style: TextStyle(
                    color: _textDark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This action cannot be undone. Are you sure you want to cancel?',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: _textMid, fontSize: 13, height: 1.5),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(dialogContext),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                            color: _bg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Center(
                            child: Text(
                              'No',
                              style: TextStyle(
                                color: _textMid,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          appointmentBloc.add(
                            CancelAppointmentEvent(appointment.appointmentId),
                          );
                          Navigator.pop(dialogContext);
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Center(
                            child: Text(
                              'Yes, Cancel',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ════════════════════════════════════════════════════════════════════
//  STATUS META HELPER
// ════════════════════════════════════════════════════════════════════
class _StatusMeta {
  final String label;
  final Color color;
  const _StatusMeta(this.label, this.color);
}

_StatusMeta _statusMeta(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return const _StatusMeta('Pending Approval', Colors.orange);

    case 'confirmed':
    case 'accepted': // Support older appointment records
      return const _StatusMeta('Confirmed', Colors.green);

    case 'rejected':
      return const _StatusMeta('Rejected', Colors.redAccent);

    case 'cancelled':
      return const _StatusMeta('Cancelled', Colors.redAccent);

    case 'completed':
      return const _StatusMeta('Completed', Colors.blue);

    default:
      return const _StatusMeta('Unknown', Colors.grey);
  }
}
