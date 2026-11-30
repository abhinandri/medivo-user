// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';

// // import '../../domain/entities/appointment_entity.dart';
// // import '../bloc/appointment_bloc.dart';
// // import '../bloc/appointment_event.dart';
// // import '../bloc/appointment_state.dart';
// // import '../widgets/appointment_card.dart';

// // class AppointmentScreen extends StatefulWidget {

// //   const AppointmentScreen({
// //     super.key,
// //   });

// //   @override
// //   State<AppointmentScreen> createState() =>
// //       _AppointmentScreenState();

// // }

// // class _AppointmentScreenState
// //     extends State<AppointmentScreen> {

// //   int selectedTab = 0;

// //   @override
// //   void initState() {

// //     super.initState();

// //     context
// //         .read<AppointmentBloc>()
// //         .add(
// //           const FetchAppointmentsEvent(),
// //         );

// //   }

// //   @override
// //   Widget build(BuildContext context) {

// //     return Scaffold(

// //       backgroundColor: const Color(0xffF8F9FD),

// //       appBar: AppBar(

// //         title: const Text(
// //           "Appointment",
// //           style: TextStyle(
// //             fontWeight: FontWeight.w600,
// //           ),
// //         ),

// //         centerTitle: true,

// //         backgroundColor: Colors.transparent,

// //         elevation: 0,

// //         foregroundColor: Colors.black,

// //       ),

// //       body: Column(

// //         children: [

// //           const SizedBox(height: 10),

// //           _buildTabs(),

// //           const SizedBox(height: 15),

// //           Expanded(

// //             child: BlocBuilder<
// //                 AppointmentBloc,
// //                 AppointmentState>(

// //               builder: (context,state){

// //                 if(state.isLoading){

// //                   return const Center(

// //                     child:
// //                     CircularProgressIndicator(),

// //                   );

// //                 }

// //                 if(state.errorMessage != null){

// //                   return Center(

// //                     child: Text(
// //                       state.errorMessage!,
// //                     ),

// //                   );

// //                 }

// //                 final appointments =
// //                 selectedTab == 0

// //                     ?

// //                 _getUpcoming(
// //                     state.appointments,
// //                 )

// //                     :

// //                 _getPast(
// //                     state.appointments,
// //                 );

// //                 if(appointments.isEmpty){

// //                   return _emptyState();

// //                 }

// //                 return ListView.builder(

// //                   padding:
// //                   const EdgeInsets.symmetric(
// //                     horizontal: 16,
// //                   ),

// //                   itemCount:
// //                   appointments.length,

// //                   itemBuilder:
// //                       (context,index){

// //                     return AppointmentCard(

// //                       appointment:
// //                       appointments[index],

// //                     );

// //                   },

// //                 );

// //               },

// //             ),

// //           ),

// //         ],

// //       ),

// //     );

// //   }

// //   Widget _buildTabs(){

// //     return Padding(

// //       padding:
// //       const EdgeInsets.symmetric(
// //         horizontal: 20,
// //       ),

// //       child: Container(

// //         height: 45,

// //         decoration: BoxDecoration(

// //           color: Colors.white,

// //           borderRadius:
// //           BorderRadius.circular(30),

// //         ),

// //         child: Row(

// //           children: [

// //             _tabButton(
// //               "Upcoming",
// //               0,
// //             ),

// //             _tabButton(
// //               "Past",
// //               1,
// //             ),

// //           ],

// //         ),

// //       ),

// //     );

// //   }

// //   Widget _tabButton(
// //       String title,
// //       int index,
// //       ){

// //     final selected =
// //         selectedTab == index;

// //     return Expanded(

// //       child: GestureDetector(

// //         onTap: (){

// //           setState(() {

// //             selectedTab = index;

// //           });

// //         },

// //         child: AnimatedContainer(

// //           duration:
// //           const Duration(
// //             milliseconds: 250,
// //           ),

// //           alignment:
// //           Alignment.center,

// //           margin:
// //           const EdgeInsets.all(4),

// //           decoration: BoxDecoration(

// //             color: selected

// //                 ? const Color(0xff00C8FF)

// //                 : Colors.transparent,

// //             borderRadius:
// //             BorderRadius.circular(25),

// //           ),

// //           child: Text(

// //             title,

// //             style: TextStyle(

// //               color: selected

// //                   ? Colors.white

// //                   : Colors.black54,

// //               fontWeight:
// //               FontWeight.w600,

// //             ),

// //           ),

// //         ),

// //       ),

// //     );

// //   }

// //   List<AppointmentEntity> _getUpcoming(
// //       List<AppointmentEntity> appointments,
// //       ){

// //     final now =
// //     DateTime.now();

// //     return appointments.where((appointment){

// //       final date =
// //       DateTime.parse(
// //         appointment.date,
// //       );

// //       return date.isAfter(now);

// //     }).toList();

// //   }

// //   List<AppointmentEntity> _getPast(
// //       List<AppointmentEntity> appointments,
// //       ){

// //     final now =
// //     DateTime.now();

// //     return appointments.where((appointment){

// //       final date =
// //       DateTime.parse(
// //         appointment.date,
// //       );

// //       return date.isBefore(now);

// //     }).toList();

// //   }

// //   Widget _emptyState(){

// //     return Column(

// //       mainAxisAlignment:
// //       MainAxisAlignment.center,

// //       children: [

// //         const Icon(

// //           Icons.calendar_month_outlined,

// //           size: 70,

// //           color: Colors.grey,

// //         ),

// //         const SizedBox(height: 15),

// //         Text(

// //           selectedTab == 0

// //               ? "No upcoming appointments"

// //               : "No past appointments",

// //           style:
// //           const TextStyle(

// //             fontSize: 16,

// //             color: Colors.grey,

// //           ),

// //         ),

// //       ],

// //     );

// //   }

// // }
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../domain/entities/appointment_entity.dart';
// import '../bloc/appointment_bloc.dart';
// import '../bloc/appointment_event.dart';
// import '../bloc/appointment_state.dart';
// import '../widgets/appointment_card.dart';

// // ─── THEME (matches Home / Doctor Details / Booking / Doctors List) ─
// const _primary = Color(0xFF00C2E8);
// const _primaryDark = Color(0xFF0090C8);
// const _primaryLight = Color(0xFFE0F7FF);
// const _bg = Color(0xFFF4F9FF);
// const _white = Colors.white;
// const _textDark = Color(0xFF0D1B2E);
// const _textMid = Color(0xFF4A6080);
// const _textLight = Color(0xFF9BB5CC);

// class AppointmentScreen extends StatefulWidget {
//   const AppointmentScreen({super.key});

//   @override
//   State<AppointmentScreen> createState() => _AppointmentScreenState();
// }

// class _AppointmentScreenState extends State<AppointmentScreen> {
//   int selectedTab = 0;
//   DateTimeRange? selectedDateRange;


//   @override
//   void initState() {
//     super.initState();

//     context.read<AppointmentBloc>().add(const FetchAppointmentsEvent());
//   }
  
// Future<void> _selectDateRange() async {
//   final pickedRange = await showDateRangePicker(
//     context: context,
//     firstDate: DateTime(2020),
//     lastDate: DateTime(2100),
//     initialDateRange: selectedDateRange,
//     helpText: 'Filter appointments by date',
//     saveText: 'Apply',
//     builder: (context, child) {
//       return Theme(
//         data: Theme.of(context).copyWith(
//           colorScheme: const ColorScheme.light(
//             primary: _primary,
//             onPrimary: Colors.white,
//             surface: Colors.white,
//             onSurface: _textDark,
//           ),
//         ),
//         child: child!,
//       );
//     },
//   );

//   if (pickedRange != null && mounted) {
//     setState(() {
//       selectedDateRange = pickedRange;
//     });
//   }
// }

// String _formatFilterDate(DateTime date) {
//   final day = date.day.toString().padLeft(2, '0');
//   final month = date.month.toString().padLeft(2, '0');

//   return '$day/$month/${date.year}';
// }

// List<AppointmentEntity> _filterByDateRange(
//   List<AppointmentEntity> appointments,
// ) {
//   final range = selectedDateRange;

//   if (range == null) return appointments;

//   final start = DateTime(
//     range.start.year,
//     range.start.month,
//     range.start.day,
//   );

//   final end = DateTime(
//     range.end.year,
//     range.end.month,
//     range.end.day,
//   );

//   return appointments.where((appointment) {
//     final parsedDate = DateTime.parse(appointment.date);

//     final appointmentDate = DateTime(
//       parsedDate.year,
//       parsedDate.month,
//       parsedDate.day,
//     );

//     return !appointmentDate.isBefore(start) &&
//         !appointmentDate.isAfter(end);
//   }).toList();
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _bg,
//       body: Column(
//         children: [
//           _header(),
//           const SizedBox(height: 18),
//           _buildTabs(),
//           const SizedBox(height: 18),
//           Expanded(
//             child: BlocBuilder<AppointmentBloc, AppointmentState>(
//               builder: (context, state) {
//                 if (state.isLoading) {
//                   return _loadingState();
//                 }

//                 if (state.errorMessage != null) {
//                   return _errorState(state.errorMessage!);
//                 }

//                 final appointments = selectedTab == 0
//                     ? _getUpcoming(state.appointments)
//                     : _getPast(state.appointments);

//                 if (appointments.isEmpty) {
//                   return _emptyState();
//                 }

//                 return ListView.builder(
//                   padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
//                   itemCount: appointments.length,
//                   itemBuilder: (context, index) {
//                     return AppointmentCard(appointment: appointments[index]);
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ════════════════════════════════════════
//   //  HEADER
//   // ════════════════════════════════════════
//   Widget _header() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [_primary, _primaryDark],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       child: SafeArea(
//         bottom: false,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 6),
//             Row(
//               children: [
//                 Container(
//                   width: 40,
//                   height: 40,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.2),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.calendar_month_rounded,
//                     color: Colors.white,
//                     size: 20,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 const Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Appointments',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 19,
//                         fontWeight: FontWeight.w800,
//                       ),
//                     ),
//                     Text(
//                       'Track your visits and history',
//                       style: TextStyle(color: Colors.white70, fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ════════════════════════════════════════
//   //  TABS
//   // ════════════════════════════════════════
//   Widget _buildTabs() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       child: Container(
//         height: 50,
//         padding: const EdgeInsets.all(5),
//         decoration: BoxDecoration(
//           color: _white,
//           borderRadius: BorderRadius.circular(30),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 12,
//               offset: const Offset(0, 6),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             _tabButton("Upcoming", 0, Icons.upcoming_rounded),
//             _tabButton("Past", 1, Icons.history_rounded),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _tabButton(String title, int index, IconData icon) {
//     final selected = selectedTab == index;

//     return Expanded(
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             selectedTab = index;
//           });
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           curve: Curves.easeOut,
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             gradient: selected
//                 ? const LinearGradient(colors: [_primary, _primaryDark])
//                 : null,
//             borderRadius: BorderRadius.circular(25),
//             boxShadow: selected
//                 ? [
//                     BoxShadow(
//                       color: _primary.withOpacity(0.35),
//                       blurRadius: 10,
//                       offset: const Offset(0, 4),
//                     ),
//                   ]
//                 : null,
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, size: 16, color: selected ? Colors.white : _textLight),
//               const SizedBox(width: 6),
//               Text(
//                 title,
//                 style: TextStyle(
//                   color: selected ? Colors.white : _textMid,
//                   fontWeight: FontWeight.w700,
//                   fontSize: 13,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ════════════════════════════════════════
//   //  FILTERS (unchanged logic)
//   // ════════════════════════════════════════
//   List<AppointmentEntity> _getUpcoming(List<AppointmentEntity> appointments) {
//     final now = DateTime.now();

//     return appointments.where((appointment) {
//       final date = DateTime.parse(appointment.date);

//       return date.isAfter(now) && appointment.status != "cancelled";
//     }).toList();
//   }

//   List<AppointmentEntity> _getPast(List<AppointmentEntity> appointments) {
//     final now = DateTime.now();

//     return appointments.where((appointment) {
//       final date = DateTime.parse(appointment.date);

//       return date.isBefore(now);
//     }).toList();
//   }

//   // ════════════════════════════════════════
//   //  LOADING STATE
//   // ════════════════════════════════════════
//   Widget _loadingState() {
//     return ListView.separated(
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
//       itemCount: 4,
//       separatorBuilder: (_, __) => const SizedBox(height: 16),
//       itemBuilder: (_, __) => Container(
//         height: 150,
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: _white,
//           borderRadius: BorderRadius.circular(22),
//         ),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               width: 56,
//               height: 56,
//               decoration: BoxDecoration(
//                 color: _primaryLight,
//                 shape: BoxShape.circle,
//               ),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(width: 120, height: 12, color: _primaryLight),
//                   const SizedBox(height: 8),
//                   Container(width: 80, height: 10, color: _primaryLight),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ════════════════════════════════════════
//   //  ERROR STATE
//   // ════════════════════════════════════════
//   Widget _errorState(String message) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 40),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 76,
//               height: 76,
//               decoration: BoxDecoration(
//                 color: Colors.red.withOpacity(0.08),
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.error_outline_rounded,
//                 color: Colors.redAccent,
//                 size: 32,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               message,
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: _textMid, fontSize: 13.5),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ════════════════════════════════════════
//   //  EMPTY STATE
//   // ════════════════════════════════════════
//   Widget _emptyState() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             width: 88,
//             height: 88,
//             decoration: const BoxDecoration(
//               color: _primaryLight,
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.calendar_month_outlined,
//               size: 38,
//               color: _primary,
//             ),
//           ),
//           const SizedBox(height: 18),
//           Text(
//             selectedTab == 0
//                 ? "No upcoming appointments"
//                 : "No past appointments",
//             style: const TextStyle(
//               fontSize: 15.5,
//               fontWeight: FontWeight.w700,
//               color: _textDark,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             selectedTab == 0
//                 ? "Book a doctor to see it here"
//                 : "Your appointment history will appear here",
//             style: const TextStyle(fontSize: 12.5, color: _textLight),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/appointment_entity.dart';
import '../bloc/appointment_bloc.dart';
import '../bloc/appointment_event.dart';
import '../bloc/appointment_state.dart';
import '../widgets/appointment_card.dart';

// ─── THEME (matches Home / Doctor Details / Booking / Doctors List) ─
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  int selectedTab = 0;

  // Added: selected calendar date range.
  DateTimeRange? selectedDateRange;

  @override
  void initState() {
    super.initState();

    context.read<AppointmentBloc>().add(const FetchAppointmentsEvent());
  }

  // Added: open the calendar and select a date range.
  Future<void> _selectDateRange() async {
    final pickedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDateRange: selectedDateRange,
      helpText: 'Filter appointments by date',
      saveText: 'Apply',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: _primary,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: _textDark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedRange != null && mounted) {
      setState(() {
        selectedDateRange = pickedRange;
      });
    }
  }

  // Added: format the selected date range for display.
  String _formatFilterDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  // Added: filter appointments without changing the existing
  // Upcoming and Past filtering functions.
  List<AppointmentEntity> _filterByDateRange(
    List<AppointmentEntity> appointments,
  ) {
    final range = selectedDateRange;

    if (range == null) {
      return appointments;
    }

    final start = DateTime(
      range.start.year,
      range.start.month,
      range.start.day,
    );

    final end = DateTime(
      range.end.year,
      range.end.month,
      range.end.day,
    );

    return appointments.where((appointment) {
      final parsedDate = DateTime.parse(appointment.date);

      final appointmentDate = DateTime(
        parsedDate.year,
        parsedDate.month,
        parsedDate.day,
      );

      return !appointmentDate.isBefore(start) &&
          !appointmentDate.isAfter(end);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Column(
        children: [
          _header(),
          const SizedBox(height: 18),
          _buildTabs(),

          // Added: show selected range and a Clear action.
          const SizedBox(height: 12),
          if (selectedDateRange != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(
                    Icons.date_range_rounded,
                    size: 17,
                    color: _primaryDark,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${_formatFilterDate(selectedDateRange!.start)}'
                      ' – '
                      '${_formatFilterDate(selectedDateRange!.end)}',
                      style: const TextStyle(
                        color: _textDark,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        selectedDateRange = null;
                      });
                    },
                    child: const Text(
                      'Clear',
                      style: TextStyle(color: _primaryDark),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),

          Expanded(
            child: BlocBuilder<AppointmentBloc, AppointmentState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return _loadingState();
                }

                if (state.errorMessage != null) {
                  return _errorState(state.errorMessage!);
                }

                // Existing Upcoming/Past filtering is preserved.
                // The selected date range is applied afterward.
                final appointments = _filterByDateRange(
                  selectedTab == 0
                      ? _getUpcoming(state.appointments)
                      : _getPast(state.appointments),
                );

                if (appointments.isEmpty) {
                  return _emptyState();
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: appointments.length,
                  itemBuilder: (context, index) {
                    return AppointmentCard(
                      appointment: appointments[index],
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

  // ════════════════════════════════════════
  //  HEADER
  // ════════════════════════════════════════
  Widget _header() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Row(
              children: [
                // Updated: calendar icon is now clickable.
                Material(
                  color: Colors.white.withOpacity(0.2),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: _selectDateRange,
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.calendar_month_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Appointments',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Track your visits and history',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  TABS
  // ════════════════════════════════════════
  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 50,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            _tabButton("Upcoming", 0, Icons.upcoming_rounded),
            _tabButton("Past", 1, Icons.history_rounded),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(String title, int index, IconData icon) {
    final selected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            gradient: selected
                ? const LinearGradient(
                    colors: [_primary, _primaryDark],
                  )
                : null,
            borderRadius: BorderRadius.circular(25),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: _primary.withOpacity(0.35),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: selected ? Colors.white : _textLight,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.white : _textMid,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  EXISTING FILTERS — UNCHANGED
  // ════════════════════════════════════════
  List<AppointmentEntity> _getUpcoming(
    List<AppointmentEntity> appointments,
  ) {
    final now = DateTime.now();

    return appointments.where((appointment) {
      final date = DateTime.parse(appointment.date);

      return date.isAfter(now) && appointment.status != "cancelled";
    }).toList();
  }

  List<AppointmentEntity> _getPast(
    List<AppointmentEntity> appointments,
  ) {
    final now = DateTime.now();

    return appointments.where((appointment) {
      final date = DateTime.parse(appointment.date);

      return date.isBefore(now);
    }).toList();
  }

  // ════════════════════════════════════════
  //  LOADING STATE — UNCHANGED
  // ════════════════════════════════════════
  Widget _loadingState() {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      itemCount: 4,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, __) => Container(
        height: 150,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: _primaryLight,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 120,
                    height: 12,
                    color: _primaryLight,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 80,
                    height: 10,
                    color: _primaryLight,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  ERROR STATE — UNCHANGED
  // ════════════════════════════════════════
  Widget _errorState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: Colors.redAccent,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _textMid,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  EMPTY STATE — UNCHANGED
  // ════════════════════════════════════════
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: const BoxDecoration(
              color: _primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calendar_month_outlined,
              size: 38,
              color: _primary,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            selectedTab == 0
                ? "No upcoming appointments"
                : "No past appointments",
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: _textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            selectedTab == 0
                ? "Book a doctor to see it here"
                : "Your appointment history will appear here",
            style: const TextStyle(
              fontSize: 12.5,
              color: _textLight,
            ),
          ),
        ],
      ),
    );
  }
}
