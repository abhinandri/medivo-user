import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';
import 'package:user_app/user/core/utils/date_utils.dart';
import 'package:user_app/user/core/utils/time_utils.dart';
import 'package:user_app/user/data/data_resources/appointment_remote_datasource.dart';
import 'package:user_app/user/data/data_resources/user_profile_remote_ds.dart';
import 'package:user_app/user/data/respositories/appointment_repository_impl.dart';
import 'package:user_app/user/data/respositories/user_profile_repository_impl.dart';
import 'package:user_app/user/domain/entities/appointment_entity.dart';
import 'package:user_app/user/domain/usecases/cancel_appointment.dart';
import 'package:user_app/user/domain/usecases/get_user_appointments.dart';
import 'package:user_app/user/domain/usecases/get_user_profile.dart';
import 'package:user_app/user/domain/usecases/update_profile_image.dart';
import 'package:user_app/user/domain/usecases/update_user_name.dart';
import 'package:user_app/user/presentation/bloc/appointment_bloc.dart';
import 'package:user_app/user/presentation/bloc/appointment_event.dart';
import 'package:user_app/user/presentation/bloc/appointment_state.dart';
import 'package:user_app/user/presentation/bloc/department_state.dart';
import 'package:user_app/user/presentation/bloc/doctor_bloc.dart';
import 'package:user_app/user/presentation/bloc/doctor_event.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_bloc.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_event.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_state.dart';
import 'package:user_app/user/presentation/screens/NotificationScreen.dart';
import 'package:user_app/user/presentation/screens/ai_chat_screen.dart';
import 'package:user_app/user/presentation/screens/appointment_screen.dart';
import 'package:user_app/user/presentation/screens/booking_screen.dart';
import 'package:user_app/user/presentation/screens/chat_list_screen.dart';
import 'package:user_app/user/presentation/screens/doctor_details_screen.dart';
import 'package:user_app/user/presentation/screens/doctors_list_screen.dart';
import 'package:user_app/user/presentation/screens/search_screen.dart';
import 'package:user_app/user/presentation/screens/user_profile_screen.dart';
import 'package:user_app/user/presentation/widgets/search_bar.dart';
import 'package:user_app/user/presentation/widgets/top_docotors_section.dart';
import '../bloc/bottom_nav_bloc.dart';
import '../bloc/bottom_nav_event.dart';
import '../bloc/bottom_nav_state.dart';
import '../bloc/department_bloc.dart';
import '../bloc/department_event.dart';
import '../../data/data_resources/department_remote_ds.dart';
import '../../data/respositories/department_repository_impl.dart';
import '../../domain/usecases/get_departments.dart';
import 'department_screen.dart';
import 'user_login_screen.dart';

// ─── THEME ───────────────────────────────────────────────────────────
// Kept your original palette but the new design leans on a slightly
// deeper cyan for gradients + accents, matching the screenshot.
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

String _getGreeting() {
  final hour = DateTime.now().hour;

  if (hour >= 5 && hour < 12) {
    return 'Good Morning 👋';
  } else if (hour >= 12 && hour < 17) {
    return 'Good Afternoon 👋';
  } else if (hour >= 17 && hour < 21) {
    return 'Good Evening 👋';
  } else {
    return 'Good Night 👋';
  }
}


  Future<void> _openReschedule(
    BuildContext context,
    AppointmentEntity appt,
  ) async {
    try {
      final doctorData = await _fetchDoctorData(appt.doctorId);

      if (!context.mounted) return;

      if (doctorData == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Doctor details not found')),
        );
        return;
      }

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BookingScreen(
            doctorData: doctorData,
            appointmentId: appt.appointmentId,
          ),
        ),
      );

      if (!context.mounted) return;

      context.read<AppointmentBloc>().add(const FetchAppointmentsEvent());
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to open rescheduling: $e')),
      );
    }
  }

  Future<Map<String, dynamic>?> _fetchDoctorData(String doctorId) async {
    final doc = await FirebaseFirestore.instance
        .collection('doctors')
        .doc(doctorId)
        .get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return {...doc.data()!, 'id': doc.id};
  }

  Future<void> _openDoctorProfile(
    BuildContext context,
    AppointmentEntity appt,
  ) async {
    try {
      final doctorData = await _fetchDoctorData(appt.doctorId);

      if (!context.mounted) return;

      if (doctorData == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Doctor details not found')),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DoctorDetailsScreen(doctorData: doctorData),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to load doctor details: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => BottomNavBloc()),
        BlocProvider(
          create: (_) => DepartmentBloc(
            GetDepartments(
              DepartmentRepositoryImpl(DepartmentRemoteDataSource()),
            ),
          )..add(LoadDepartments()),
        ),
        BlocProvider(
          create: (_) => AppointmentBloc(
            GetUserAppointments(
              AppointmentRepositoryImpl(
                AppointmentRemoteDatasource(
                  FirebaseFirestore.instance,
                  FirebaseAuth.instance,
                ),
              ),
            ),
            CancelAppointment(
              AppointmentRepositoryImpl(
                AppointmentRemoteDatasource(
                  FirebaseFirestore.instance,
                  FirebaseAuth.instance,
                ),
              ),
            ),
          )..add(const FetchAppointmentsEvent()),
        ),

        BlocProvider(
  create: (_) {
    final remoteDataSource = UserProfileRemoteDataSource();
    final repository = UserProfileRepositoryImpl(remoteDataSource);

    return UserProfileBloc(
      getUserProfile: GetUserProfile(repository),
      updateUserName: UpdateUserName(repository),
      updateProfileImage: UpdateProfileImage(repository),
    )..add(LoadUserProfileEvent());
  },
),
      ],
      child: Scaffold(
        backgroundColor: _bg,
        extendBody: true,
        // body: BlocBuilder<BottomNavBloc, BottomNavState>(
        //   builder: (context, state) {
        //     switch (state.index) {
        //       case 0:
        //         return _homeBody(context);

        //       case 1:
        //         return AppointmentScreen();
        //       case 2:
        //         return ChatlistScreen();
        //       case 3:
        //         // return _profileBody(context);
        //         return UserProfileScreen();
        //       default:
        //         return _homeBody(context);
        //     }
        //   },
        // ),
        // bottomNavigationBar: _bottomNav(),

body: Stack(
  children: [
    Positioned.fill(
      child: BlocBuilder<BottomNavBloc, BottomNavState>(
        builder: (context, state) {
          switch (state.index) {
            case 0:
              return _homeBody(context);
            case 1:
              return AppointmentScreen();
            case 2:
              return ChatlistScreen();
            case 3:
              return UserProfileScreen();
            default:
              return _homeBody(context);
          }
        },
      ),
    ),

    // Floating navigation — no full-width background.
    Positioned(
      left: 20,
      right: 20,
      bottom: 12,
      child: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: _bottomNav(),
          ),
        ),
      ),
    ),
  ],
),
      ),
    );
  }

  // ════════════════════════════════════════
  //  HOME BODY
  // ════════════════════════════════════════
  Widget _homeBody(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _topHeader(context),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  // Padding(
                  // padding: const EdgeInsets.only(left: 16.0),
                  _sectionHeader('Upcoming Appointments', () {}),
                  // ),
                  const SizedBox(height: 14),
                  _upcomingAppointmentsSection(),

                  const SizedBox(height: 26),
                  _sectionHeader(
                    'Specialties',
                    () => _openDepartments(context),
                  ),
                  const SizedBox(height: 14),
                  _categories(context),
                  const SizedBox(height: 26),
                  _sectionHeader('Top Doctors', () {}),
                  const SizedBox(height: 14),
                  TopDoctorsSection(),
                  const SizedBox(height: 26),
                  // _aiSymptomCard(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  HEADER (greeting + search)
  // ════════════════════════════════════════
  
Widget _topHeader(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<UserProfileBloc, UserProfileState>(
          builder: (context, state) {
            final photoUrl = state.photoUrl?.trim() ?? '';
            final name = state.name.trim();

            return Row(
              children: [
                // Profile avatar
                InkWell(
                  onTap:(){
  context.read<BottomNavBloc>().add(ChangeTab(3));
                  },
                  child: Container(
                    width: 52,
                    height: 52,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: _primary.withOpacity(0.25),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _primaryDark.withOpacity(0.10),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: photoUrl.isNotEmpty
                          ? Image.network(
                              photoUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _profileFallbackIcon(),
                            )
                          : _profileFallbackIcon(),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Greeting and patient name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              _getGreeting().replaceAll(' 👋', ''),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: _textMid,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            '👋',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      Text(
                        name.isEmpty ? 'there' : name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _textDark,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.25,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // AI assistant
                _headerIconBtn(
                  Icons.auto_awesome_rounded,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AiSymptomCheckerScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(width: 8),

                // Notifications
                _headerIconBtn(
                  Icons.notifications_none_rounded,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationScreen(),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 20),

        // Existing search functionality — unchanged
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider.value(
                  value: context.read<DoctorBloc>()
                    ..add(LoadDoctorsEvent()),
                  child: SearchScreen(),
                ),
              ),
            );
          },
          child: SearchBarWidget(),
        ),
      ],
    ),
  );
}




// Widget _headerIconBtn(
//   IconData icon,
//   VoidCallback onTap,
// ) {
//   return Material(
//     color: Colors.white,
//     borderRadius: BorderRadius.circular(16),
//     child: InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         width: 46,
//         height: 46,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: _divider,
//             width: 1,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: _primaryDark.withOpacity(0.07),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Icon(
//           icon,
//           color: _primaryDark,
//           size: 21,
//         ),
//       ),
//     ),
//   );
// }

Widget _headerIconBtn(
  IconData icon,
  VoidCallback onTap,
) {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: _primaryLight.withOpacity(0.65),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _primary.withOpacity(0.10),
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          color: _primaryDark,
          size: 20,
        ),
      ),
    ),
  );
}

Widget _profileFallbackIcon() {
  return const Center(
    child: Icon(
      Icons.person_rounded,
      size: 30,
      color: _primaryDark,
    ),
  );
}



  Widget _sectionHeader(String title, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: _textDark,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: const Text(
            'View All',
            style: TextStyle(
              color: _primaryDark,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════
  //  UPCOMING APPOINTMENTS
  // ════════════════════════════════════════
  // NOTE: wire this to your real AppointmentBloc/model. Shown here with
  // a small local model + mock list so the UI can be dropped in directly;
  // swap `_mockAppointments` for your bloc's state list.
  Widget _upcomingAppointmentsSection() {
    return BlocBuilder<AppointmentBloc, AppointmentState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const SizedBox(
            height: 190,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.errorMessage != null) {
          return SizedBox(
            height: 190,
            child: Center(
              child: Text(state.errorMessage!, textAlign: TextAlign.center),
            ),
          );
        }

        final now = DateTime.now();

        final appointments =
            state.appointments.where((appointment) {
              final date = DateTime.parse(appointment.date);

              return date.isAfter(now) &&
                  appointment.status.toLowerCase() != 'cancelled';
            }).toList()..sort(
              (a, b) =>
                  DateTime.parse(a.date).compareTo(DateTime.parse(b.date)),
            );

        if (appointments.isEmpty) {
          return _emptyAppointmentCard();
        }

        return SizedBox(
          height: 190,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: appointments.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              return _appointmentCard(context, appointments[index]);
            },
          ),
        );
      },
    );
  }

  //   Widget _stackedAppointmentCard(_Appointment appt) {
  //   return SizedBox(
  //     width: 350,
  //     height: 215,
  //     child: Stack(
  //       alignment: Alignment.topCenter,
  //       clipBehavior: Clip.none,
  //       children: [

  //         // Back card
  //         Positioned(
  //           top: 0,
  //           child: Container(
  //             width: 300,
  //             height: 40,
  //             decoration: BoxDecoration(
  //               color: _primary.withOpacity(0.18),
  //               borderRadius: BorderRadius.circular(24),
  //             ),
  //           ),
  //         ),

  //         // Middle card
  //         Positioned(
  //           top: 8,
  //           child: Container(
  //             width: 325,
  //             height: 40,
  //             decoration: BoxDecoration(
  //               color: _primary.withOpacity(0.28),
  //               borderRadius: BorderRadius.circular(24),
  //             ),
  //           ),
  //         ),

  //         // Main card
  //         Positioned(
  //           top: 16,
  //           child: _appointmentCard(appt),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _appointmentCard(BuildContext context, AppointmentEntity appt) {
    return Container(
      width: 350,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _primary.withOpacity(0.3),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.5)),
                  image: appt.doctorImage.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(appt.doctorImage),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: appt.doctorImage.isEmpty
                    ? const Icon(Icons.person, color: Colors.white, size: 24)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appt.doctorName,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      appt.specialization,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.22),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.videocam_outlined,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _apptInfoChip(
                Icons.calendar_today_outlined,
                DateFormatter.formatDate(appt.date),
              ),
              const SizedBox(width: 8),
              _apptInfoChip(Icons.access_time, formatToAmPm(appt.time)),
            ],
          ),
          const Spacer(),
          const Spacer(),
          const Spacer(),

          Row(
            children: [
              Expanded(
                child: _apptActionBtn(
                  'Re-Schedule',
                  filled: false,
                  onTap: () {
                    _openReschedule(context, appt);
                    // We'll connect the actual rescheduling flow next.
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _apptActionBtn(
                  'View Profile',
                  filled: true,
                  onTap: () {
                    _openDoctorProfile(context, appt);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _apptInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 13),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _apptActionBtn(
    String label, {
    required bool filled,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: filled ? Colors.white : Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: filled
              ? null
              : Border.all(color: Colors.white.withOpacity(0.5)),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: filled ? _primaryDark : Colors.white,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _emptyAppointmentCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _divider),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.calendar_month_outlined,
            color: _textLight,
            size: 32,
          ),
          const SizedBox(height: 10),
          const Text(
            'No upcoming appointments',
            style: TextStyle(color: _textMid, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  SPECIALTIES (circular icons)
  // ════════════════════════════════════════
  Widget _categories(BuildContext context) {
    return BlocBuilder<DepartmentBloc, DepartmentState>(
      builder: (context, state) {
        if (state.status == DepartmentStatus.loading) {
          return _shimmerCategories();
        }
        if (state.status == DepartmentStatus.failure) {
          return Text(
            state.error ?? 'Failed to load',
            style: const TextStyle(color: Colors.red),
          );
        }
        if (state.status == DepartmentStatus.success) {
          final departments = state.departments.take(5).toList();
          return SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: departments.length,
              separatorBuilder: (_, __) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final dep = departments[index];
                return _categoryCircle(
                  context: context,
                  emoji: _departmentEmoji(dep.name),
                  title: dep.name,
                  color: _departmentColor(dep.name),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DoctorsListScreen(departmentName: dep.name),
                    ),
                  ),
                );
              },
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _categoryCircle({
    required BuildContext context,
    required String emoji,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 68,
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 26)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _textDark,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _shimmerCategories() {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemBuilder: (_, __) => Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: _divider,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(height: 8),
            Container(width: 44, height: 10, color: _divider),
          ],
        ),
      ),
    );
  }

  void _openDepartments(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => DepartmentBloc(
            GetDepartments(
              DepartmentRepositoryImpl(DepartmentRemoteDataSource()),
            ),
          )..add(LoadDepartments()),
          child: const DepartmentsScreen(),
        ),
      ),
    );
  }

  // ════════════════════════════════════════

  //

  // ════════════════════════════════════════
  //  PROFILE
  // ════════════════════════════════════════
  Widget _profileBody(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_primary, _primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: _primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.5),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 42,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 26,
                          height: 26,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: _primary,
                            size: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'My Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Manage your account',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _profileTile(
              Icons.person_outline,
              'Edit Profile',
              'Update your info',
              () {},
            ),
            const SizedBox(height: 12),
            _profileTile(
              Icons.calendar_month_outlined,
              'My Appointments',
              'View & manage',
              () {},
            ),
            const SizedBox(height: 12),
            _profileTile(
              Icons.favorite_border,
              'Saved Doctors',
              'Your favourites',
              () {},
            ),
            const SizedBox(height: 12),
            _profileTile(
              Icons.settings_outlined,
              'Settings',
              'App preferences',
              () {},
            ),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () => _showLogoutDialog(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.red.withOpacity(0.2)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout_rounded,
                      color: Colors.redAccent,
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _primaryLight,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: _primary, size: 22),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _textDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.5,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: _textLight, fontSize: 12),
                ),
              ],
            ),
            const Spacer(),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: _bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.chevron_right,
                color: _textLight,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════
  //  BOTTOM NAV
  // ════════════════════════════════════════
  // Widget _bottomNav() {
  //   return BlocBuilder<BottomNavBloc, BottomNavState>(
  //     builder: (context, state) {
  //       return Container(
  //         decoration: BoxDecoration(
  //           color: _white,
  //           boxShadow: [
  //             BoxShadow(
  //               color: Colors.black.withOpacity(0.08),
  //               blurRadius: 20,
  //               offset: const Offset(0, -4),
  //             ),
  //           ],
  //         ),
  //         child: SafeArea(
  //           top: false,
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
  //             child: Row(
  //               mainAxisAlignment: MainAxisAlignment.spaceAround,
  //               children: [
  //                 _navItem(
  //                   context,
  //                   0,
  //                   Icons.home_rounded,
  //                   Icons.home_outlined,
  //                   'Home',
  //                   state.index,
  //                 ),
  //                 _navItem(
  //                   context,
  //                   1,
  //                   Icons.calendar_month_rounded,
  //                   Icons.calendar_month_outlined,
  //                   'Appointment',
  //                   state.index,
  //                 ),
  //                 _navItem(
  //                   context,
  //                   2,
  //                   Icons.chat_bubble_rounded,
  //                   Icons.chat_bubble_outline_rounded,
  //                   'Chat',
  //                   state.index,
  //                 ),
  //                 _navItem(
  //                   context,
  //                   3,
  //                   Icons.person_rounded,
  //                   Icons.person_outline_rounded,
  //                   'Profile',
  //                   state.index,
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

Widget _bottomNav() {
  return BlocBuilder<BottomNavBloc, BottomNavState>(
    builder: (context, state) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xD9FFFFFF),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: Colors.white.withOpacity(0.65),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: _primaryDark.withOpacity(0.12),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 7,
              vertical: 7,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _navItem(
                    context, 0,
                    Icons.home_rounded,
                    Icons.home_outlined,
                    'Home',
                    state.index,
                  ),
                ),
                Expanded(
                  child: _navItem(
                    context, 1,
                    Icons.calendar_month_rounded,
                    Icons.calendar_month_outlined,
                    'Appointments',
                    state.index,
                  ),
                ),
                Expanded(
                  child: _navItem(
                    context, 2,
                    Icons.chat_bubble_rounded,
                    Icons.chat_bubble_outline_rounded,
                    'Chat',
                    state.index,
                  ),
                ),
                Expanded(
                  child: _navItem(
                    context, 3,
                    Icons.person_rounded,
                    Icons.person_outline_rounded,
                    'Profile',
                    state.index,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

//   Widget _navItem(
//     BuildContext context,
//     int index,
//     IconData activeIcon,
//     IconData inactiveIcon,
//     String label,
//     int currentIndex,
//   ) {
//     final isActive = index == currentIndex;
//     return GestureDetector(
//      onTap: () {
//   if (index == 0) {
//     context.read<UserProfileBloc>().add(LoadUserProfileEvent());
//   }

//   context.read<BottomNavBloc>().add(ChangeTab(index));
// },
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         curve: Curves.easeOut,
//         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
//         decoration: BoxDecoration(
//           color: isActive ? _primaryLight : Colors.transparent,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               isActive ? activeIcon : inactiveIcon,
//               color: isActive ? _primary : _textLight,
//               size: 24,
//             ),
//             const SizedBox(height: 3),
//             Text(
//               label,
//               style: TextStyle(
//                 color: isActive ? _primary : _textLight,
//                 fontSize: 10,
//                 fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }


Widget _navItem(
  BuildContext context,
  int index,
  IconData selectedIcon,
  IconData unselectedIcon,
  String label,
  int currentIndex,
) {
  final bool isSelected = currentIndex == index;

  return GestureDetector(
    onTap: () {
      if (index == 0) {
        context.read<UserProfileBloc>().add(
          LoadUserProfileEvent(),
        );
      }

      context.read<BottomNavBloc>().add(
        ChangeTab(index),
      );
    },
    behavior: HitTestBehavior.opaque,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.symmetric(
        vertical: 9,
        horizontal: 4,
      ),
      decoration: BoxDecoration(
        color: isSelected
            ? _primaryLight.withOpacity(0.9)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Icon(
              isSelected ? selectedIcon : unselectedIcon,
              key: ValueKey(isSelected),
              size: 22,
              color: isSelected ? _primary : _textLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: isSelected ? _primary : _textLight,
            ),
          ),
        ],
      ),
    ),
  );
}
}

// ════════════════════════════════════════════════════════════════════
//  MOCK APPOINTMENT MODEL (swap for your real AppointmentBloc/model)
// ════════════════════════════════════════════════════════════════════
class _Appointment {
  final String doctorName;
  final String specialty;
  final String date;
  final String time;
  final String? photoUrl;

  const _Appointment({
    required this.doctorName,
    required this.specialty,
    required this.date,
    required this.time,
    this.photoUrl,
  });
}

const _mockAppointments = [
  _Appointment(
    doctorName: 'Dr. Emily Stone',
    specialty: 'Pediatrician',
    date: '18 Nov, Monday',
    time: '9pm - 9:30pm',
  ),
];

// ════════════════════════════════════════════════════════════════════
//  HELPERS
// ════════════════════════════════════════════════════════════════════

String _departmentEmoji(String name) {
  final n = name.toLowerCase();
  if (n.contains('cardio')) return '🫀';
  if (n.contains('neuro')) return '🧬';
  if (n.contains('ortho')) return '🦴';
  if (n.contains('pediatric') || n.contains('child')) return '👶';
  if (n.contains('derma') || n.contains('skin')) return '🧴';
  if (n.contains('ent') && n.contains('hear')) return '👂';
  if (n.contains('eye') || n.contains('ophthal')) return '👁️';
  if (n.contains('dental') || n.contains('tooth') || n.contains('dentist'))
    return '🦷';
  if (n.contains('gyne') ||
      n.contains('gynaec') ||
      n.contains('obg') ||
      n.contains('gyna'))
    return '🤰';
  if (n.contains('psych') ||
      n.contains('mental') ||
      n.contains('counsel') ||
      n.contains('pyschology'))
    return '🧠';
  if (n.contains('general')) return '🏥';
  return '🏥';
}

Color _departmentColor(String name) {
  final n = name.toLowerCase();
  if (n.contains('cardio')) return const Color(0xFFFF6B6B);
  if (n.contains('neuro')) return const Color(0xFF00C8FF);
  if (n.contains('ortho')) return const Color(0xFF00C9A7);
  if (n.contains('pediatric')) return const Color(0xFFFFB300);
  if (n.contains('derma')) return const Color(0xFFAB5CC6);
  if (n.contains('gyne') || n.contains('obg')) return const Color(0xFFFF4081);
  if (n.contains('psych') || n.contains('mental'))
    return const Color(0xFF7B61FF);
  if (n.contains('dental')) return const Color(0xFF29B6F6);
  if (n.contains('eye') || n.contains('ophthal'))
    return const Color(0xFF26A69A);
  return const Color(0xFF78909C);
}

void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Colors.redAccent,
                  size: 32,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Logout',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Are you sure you want to logout from Elvara?',
                textAlign: TextAlign.center,
                style: TextStyle(color: _textMid, fontSize: 14, height: 1.6),
              ),
              const SizedBox(height: 26),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: _bg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: _textMid,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        Navigator.pop(context);
                        await FirebaseAuth.instance.signOut();
                        if (!context.mounted) return;
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const UserLoginScreen(),
                          ),
                          (_) => false,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.red.shade400, Colors.red.shade600],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.25),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            'Logout',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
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
