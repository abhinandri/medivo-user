// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:user_app/core/utils/time_utils.dart';
// import 'package:user_app/user/data/respositories/booking_repository_impl.dart';
// import 'package:user_app/user/data/services/stripe_service.dart';
// import 'package:user_app/user/domain/usecases/create_booking.dart';
// import 'package:user_app/user/domain/usecases/make_payment.dart';
// import '../bloc/booking_bloc.dart';
// import '../bloc/booking_event.dart';
// import '../bloc/booking_state.dart';

// class BookingScreen extends StatelessWidget {
//   final Map<String, dynamic> doctorData;

//   const BookingScreen({super.key, required this.doctorData});

//   @override
//   Widget build(BuildContext context) {
//     final availability =
//         doctorData['availability'] as Map<String, dynamic>? ?? {};

//     return BlocProvider(
//       create: (_) {
//         final repository = BookingRepositoryImpl(FirebaseFirestore.instance);

//         final usecase = CreateBooking(repository);
// final stripeService = StripeService();   // 🔥 add this
//     final makePaymentUsecase = MakePayment(stripeService);  // 🔥 add this

//         return BookingBloc(usecase,makePaymentUsecase);
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF4F6FA),
//         appBar: AppBar(
//           centerTitle: true,
//           title: const Text("Book Appointment"),
//           backgroundColor: const Color(0xFF00C8FF),
//           foregroundColor: Colors.white,
//         ),
//         body: BlocListener<BookingBloc, BookingState>(
//           listener: (context, state) {
//             if (state.isSuccess) {
//               ScaffoldMessenger.of(
//                 context,
//               ).showSnackBar(SnackBar(content: Text('Booking Successful!')));

//               Navigator.pop(context);
//             }
//             if (state.errorMessage != null) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text(state.errorMessage!),
//                   ),
//                 );
//               }


//           },
//           child: BlocBuilder<BookingBloc, BookingState>(
//             builder: (context, state) {
//               return SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// 👨‍⚕️ Doctor Card
//                     Container(
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(18),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             blurRadius: 10,
//                             offset: const Offset(0, 6),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         children: [
//                           const CircleAvatar(
//                             radius: 30,
//                             child: Icon(Icons.person),
//                           ),
//                           const SizedBox(width: 12),
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 doctorData['name'] ?? '',
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               Text(
//                                 doctorData['departmentName'] ?? '',
//                                 style: const TextStyle(color: Colors.grey),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 24),

//                     /// 📅 Select Date
//                     const Text(
//                       "Select Date",
//                       style: TextStyle(fontWeight: FontWeight.w600),
//                     ),

//                     const SizedBox(height: 12),

//                     Wrap(
//                       spacing: 8,
//                       children: availability.keys.map((date) {
//                         final isSelected = state.selectedDate == date;

//                         return GestureDetector(
//                           onTap: () {
//                             context.read<BookingBloc>().add(
//                               SelectDateEvent(date),
//                             );
//                           },
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 14,
//                               vertical: 8,
//                             ),
//                             decoration: BoxDecoration(
//                               color: isSelected
//                                   ? const Color(0xFF00C8FF)
//                                   : Colors.white,
//                               borderRadius: BorderRadius.circular(12),
//                               border: Border.all(
//                                 color: const Color(0xFF00C8FF),
//                               ),
//                             ),
//                             child: Text(
//                               date,
//                               style: TextStyle(
//                                 color: isSelected ? Colors.white : Colors.black,
//                               ),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),

//                     const SizedBox(height: 24),

//                     /// ⏰ Time Slots
//                     if (state.selectedDate != null) ...[
//                       const Text(
//                         "Available Slots",
//                         style: TextStyle(fontWeight: FontWeight.w600),
//                       ),
//                       const SizedBox(height: 12),
//                       Wrap(
//                         spacing: 8,
//                         runSpacing: 8,
//                         children:
//                             List<String>.from(
//                               availability[state.selectedDate],
//                             ).map((time) {
//                               final isSelected = state.selectedTime == time;

//                               return GestureDetector(
//                                 onTap: () {
//                                   context.read<BookingBloc>().add(
//                                     SelectTimeEvent(time),
//                                   );
//                                 },
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 14,
//                                     vertical: 8,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: isSelected
//                                         ? const Color(0xFF00C8FF)
//                                         : Colors.white,
//                                     borderRadius: BorderRadius.circular(12),
//                                     border: Border.all(
//                                       color: const Color(0xFF00C8FF),
//                                     ),
//                                   ),
//                                   child: Text(
//                                     formatToAmPm(time),
//                                     style: TextStyle(
//                                       color: isSelected
//                                           ? Colors.white
//                                           : Colors.black,
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             }).toList(),
//                       ),
//                     ],

//                     const SizedBox(height: 40),

//                     /// 🔥 BOOK BUTTON
//                     SizedBox(
//                       width: double.infinity,
//                       height: 52,
//                       child: ElevatedButton(
//                         onPressed:
//                             state.selectedDate == null ||
//                                 state.selectedTime == null ||
//                                 state.isLoading
//                             ? null
//                             : () {
//                                 context.read<BookingBloc>().add(
//                                   ConfirmBookingEvent(
//                                     doctorId: doctorData['id']??'',
//                                     doctorName: doctorData['name']??'',
//                                     doctorImage: doctorData['profileImageUrl']??'',
//                                     specialization: doctorData['departmentName']??'',
//                                     date: state.selectedDate!,
//                                     time: state.selectedTime!,
//                                     amount:
//                                         (doctorData['consultationFee'] as num)
//                                             .toDouble(),
//                                   ),
//                                 );
//                               },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF00C8FF),
//                         ),
//                         child: state.isLoading
//                             ? const CircularProgressIndicator(
//                                 color: Colors.white,
//                               )
//                             : const Text(
//                                 "BOOK NOW",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/core/utils/date_utils.dart';
import 'package:user_app/user/core/utils/time_utils.dart';
import 'package:user_app/user/data/data_resources/appointment_remote_datasource.dart';
import 'package:user_app/user/data/respositories/appointment_repository_impl.dart';
import 'package:user_app/user/data/respositories/booking_repository_impl.dart';
import 'package:user_app/user/core/services/stripe_service.dart';
import 'package:user_app/user/domain/usecases/create_booking.dart';
import 'package:user_app/user/domain/usecases/make_payment.dart';
import 'package:user_app/user/domain/usecases/reschedule_appointment.dart';
import 'package:user_app/user/presentation/screens/booking_success_screen.dart';
import '../bloc/booking_bloc.dart';
import '../bloc/booking_event.dart';
import '../bloc/booking_state.dart';

// ─── THEME (matches Home + Doctor Details screens) ──────────────────
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);

class BookingScreen extends StatelessWidget {
  final Map<String, dynamic> doctorData;
  final String? appointmentId;

  const BookingScreen({
    super.key,
    required this.doctorData,
    this.appointmentId,
  });

  bool get isRescheduling => appointmentId != null;

  @override
  Widget build(BuildContext context) {
    final availability =
        doctorData['availability'] as Map<String, dynamic>? ?? {};

    return BlocProvider(
      create: (_) {
        final repository = BookingRepositoryImpl(FirebaseFirestore.instance);

        final usecase = CreateBooking(repository);
        final stripeService = StripeService(); // 🔥 add this
        final makePaymentUsecase = MakePayment(stripeService); // 🔥 add this


  // Reschedule dependencies
    final appointmentDatasource = AppointmentRemoteDatasource(
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
    );
    
  final appointmentRepository = AppointmentRepositoryImpl(
      appointmentDatasource,
    );

    final rescheduleUsecase = RescheduleAppointment(
      appointmentRepository,
    );

        return BookingBloc(usecase, makePaymentUsecase,rescheduleUsecase);
      },
      child: Scaffold(
        backgroundColor: _bg,
        body: BlocListener<BookingBloc, BookingState>(
          listener: (context, state) {
          if (state.isSuccess) {
  if (isRescheduling) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Appointment rescheduled successfully!'),
      ),
    );

    Navigator.pop(context);
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BookingSuccessScreen(
          bookingId: state.bookingId ?? '',
          doctorName: doctorData['name'] ?? '',
          doctorImage: doctorData['profileImageUrl'] ?? '',
          specialization: doctorData['departmentName'] ?? '',
          date: state.selectedDate ?? '',
          time: state.selectedTime ?? '',
          amount: (doctorData['consultationFee'] as num).toDouble(),
        ),
      ),
    );
  }
}
            if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage!)),
              );
            }
          },
          child: BlocBuilder<BookingBloc, BookingState>(
            builder: (context, state) {
              final canBook = state.selectedDate != null &&
                  state.selectedTime != null &&
                  !state.isLoading;

              return Stack(
                children: [
                  SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _header(context),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 170),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 18),
                              _doctorCard(),
                              const SizedBox(height: 28),
                              _sectionTitle(
                                Icons.calendar_month_rounded,
                                'Select Date',
                              ),
                              const SizedBox(height: 14),
                              _dateSelector(context, availability, state),
                              if (state.selectedDate != null) ...[
                                const SizedBox(height: 28),
                                _sectionTitle(
                                  Icons.access_time_filled_rounded,
                                  'Available Slots',
                                ),
                                const SizedBox(height: 14),
                                _timeSelector(context, availability, state),
                              ],
                              const SizedBox(height: 28),
                              if (state.selectedDate != null &&
                                  state.selectedTime != null)
                                _summaryCard(state),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _topNavBar(context),
                  _bookingBar(context, state, canBook),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  TOP NAV
  // ════════════════════════════════════════
  Widget _topNavBar(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.4)),
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: 14),
            const Text(
              'Book Appointment',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  HEADER
  // ════════════════════════════════════════
  Widget _header(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.only(top: 56),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Reserve your slot',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Pick a date and time that works for you',
                style: TextStyle(color: Colors.white70, fontSize: 12.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  DOCTOR CARD
  // ════════════════════════════════════════
  Widget _doctorCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [_primary, _primaryDark],
              ),
            ),
            child: doctorData['profileImageUrl'] != null &&
                    (doctorData['profileImageUrl'] as String).isNotEmpty
                ? ClipOval(
                    child: Image.network(
                      doctorData['profileImageUrl'],
                      fit: BoxFit.cover,
                      width: 58,
                      height: 58,
                    ),
                  )
                : const Icon(Icons.person, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctorData['name'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15.5,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _primaryLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    doctorData['departmentName'] ?? '',
                    style: const TextStyle(
                      color: _primaryDark,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Fee',
                style: TextStyle(color: _textLight, fontSize: 10.5),
              ),
              Text(
                '₹${doctorData['consultationFee'] ?? '-'}',
                style: const TextStyle(
                  color: _textDark,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  SECTION TITLE
  // ════════════════════════════════════════
  Widget _sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: _primary, size: 18),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 15.5,
            color: _textDark,
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════
  //  DATE SELECTOR
  // ════════════════════════════════════════
  Widget _dateSelector(
    BuildContext context,
    Map<String, dynamic> availability,
    BookingState state,
  ) {
    final dates = availability.keys.toList();
    if (dates.isEmpty) {
      return _emptyNotice('No available dates for this doctor yet');
    }
    return SizedBox(
      height: 74,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final date = dates[index];
          final isSelected = state.selectedDate == date;

          return GestureDetector(
            onTap: () {
              context.read<BookingBloc>().add(SelectDateEvent(date));
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 78,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? const LinearGradient(
                        colors: [_primary, _primaryDark],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : null,
                color: isSelected ? null : _white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? Colors.transparent : _divider,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: _primary.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 15,
                    color: isSelected ? Colors.white : _textLight,
                  ),
                  const SizedBox(height: 6),
                  Text(
  DateFormatter.formatDate(date),
  textAlign: TextAlign.center,
  maxLines: 2,
  style: TextStyle(
    color: isSelected ? Colors.white : _textDark,
    fontWeight: FontWeight.w700,
    fontSize: 11.5,
  ),
)
                  // Text(
                  //   date,
                  //   textAlign: TextAlign.center,
                  //   maxLines: 2,
                  //   style: TextStyle(
                  //     color: isSelected ? Colors.white : _textDark,
                  //     fontWeight: FontWeight.w700,
                  //     fontSize: 11.5,
                  //   ),
                  // ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ════════════════════════════════════════
  //  TIME SELECTOR
  // ════════════════════════════════════════
  Widget _timeSelector(
    BuildContext context,
    Map<String, dynamic> availability,
    BookingState state,
  ) {
    final times = List<String>.from(availability[state.selectedDate] ?? []);
    if (times.isEmpty) {
      return _emptyNotice('No slots available for this date');
    }
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: times.map((time) {
        final isSelected = state.selectedTime == time;

        return GestureDetector(
          onTap: () {
            context.read<BookingBloc>().add(SelectTimeEvent(time));
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(colors: [_primary, _primaryDark])
                  : null,
              color: isSelected ? null : _white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isSelected ? Colors.transparent : _divider,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: _primary.withOpacity(0.28),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 14,
                  color: isSelected ? Colors.white : _textLight,
                ),
                const SizedBox(width: 6),
                Text(
                  formatToAmPm(time),
                  style: TextStyle(
                    color: isSelected ? Colors.white : _textDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _emptyNotice(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _divider),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: _textLight, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: _textMid, fontSize: 12.5),
            ),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  SUMMARY CARD
  // ════════════════════════════════════════
  Widget _summaryCard(BookingState state) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _primaryLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _primary.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.event_available_rounded, color: _primaryDark, size: 18),
              SizedBox(width: 8),
              Text(
                'Appointment Summary',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                  color: _primaryDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _summaryRow('Doctor', doctorData['name'] ?? ''),
          const SizedBox(height: 6),
_summaryRow(
  'Date',
  DateFormatter.formatDate(state.selectedDate ?? ''),
),          const SizedBox(height: 6),
          _summaryRow('Time', formatToAmPm(state.selectedTime ?? '')),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: _textMid, fontSize: 12.5),
        ),
        Text(
          value,
          style: const TextStyle(
            color: _textDark,
            fontWeight: FontWeight.w700,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════
  //  STICKY BOOKING BAR
  // ════════════════════════════════════════
  Widget _bookingBar(BuildContext context, BookingState state, bool canBook) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 24,
              offset: const Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Amount',
                    style: TextStyle(color: _textLight, fontSize: 11.5),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '₹${doctorData['consultationFee'] ?? '-'}',
                    style: const TextStyle(
                      color: _textDark,
                      fontWeight: FontWeight.w800,
                      fontSize: 19,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: GestureDetector(
                  onTap: !canBook
                  ? null
                  : () {
                      if (isRescheduling) {
                        context.read<BookingBloc>().add(
                          RescheduleBookingEvent(
                            appointmentId: appointmentId!,
                            date: state.selectedDate!,
                            time: state.selectedTime!,
                          ),
                        );
                      } else {
                        context.read<BookingBloc>().add(
                          ConfirmBookingEvent(
                            doctorId: doctorData['id'] ?? '',
                            doctorName: doctorData['name'] ?? '',
                            doctorImage: doctorData['profileImageUrl'] ?? '',
                            specialization: doctorData['departmentName'] ?? '',
                            date: state.selectedDate!,
                            time: state.selectedTime!,
                            amount: (doctorData['consultationFee'] as num).toDouble(),
                          ),
                        );
                      }
                    },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: canBook
                          ? const LinearGradient(
                              colors: [_primary, _primaryDark],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            )
                          : null,
                      color: canBook ? null : _divider,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: canBook
                          ? [
                              BoxShadow(
                                color: _primary.withOpacity(0.35),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: state.isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.4,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  isRescheduling ? 'RESCHEDULE APPOINTMENT' : 'BOOK NOW',
                                  style: TextStyle(
                                    color: canBook ? Colors.white : _textLight,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14.5,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                if (canBook) ...[
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.arrow_forward_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ],
                              ],
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}