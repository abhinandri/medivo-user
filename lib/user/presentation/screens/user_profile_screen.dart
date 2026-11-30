// // import 'package:flutter/material.dart';
// // import 'package:firebase_auth/firebase_auth.dart';

// // import 'user_login_screen.dart';

// // class UserProfileScreen extends StatefulWidget {
// //   const UserProfileScreen({super.key});

// //   @override
// //   State<UserProfileScreen> createState() => _UserProfileScreenState();
// // }

// // class _UserProfileScreenState extends State<UserProfileScreen> {
// // Future<void> _confirmLogout(BuildContext context) async {
// //   final shouldLogout = await showDialog<bool>(
// //     context: context,
// //     barrierDismissible: false,
// //     builder: (context) {
// //       return AlertDialog(
// //         title: const Text('Logout'),
// //         content: const Text('Are you sure you want to logout?'),
// //         actions: [
// //           TextButton(
// //             onPressed: () => Navigator.pop(context, false),
// //             child: const Text('Cancel'), 
// //           ),
// //           TextButton(
// //             onPressed: () => Navigator.pop(context, true),
// //             child: const Text(
// //               'Logout',
// //               style: TextStyle(color: Colors.red),
// //             ),
// //           ),
// //         ],
// //       );
// //     },
// //   );

// //   if (shouldLogout == true) {
// //     await FirebaseAuth.instance.signOut();

// //     if (context.mounted) {
// //       Navigator.pushAndRemoveUntil(
// //         context,
// //         MaterialPageRoute(builder: (_) => const UserLoginScreen()),
// //         (_) => false,
// //       );
// //     }
// //   }
// // }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(20),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           const SizedBox(height: 30),

// //           const CircleAvatar(
// //             radius: 40,
// //             child: Icon(Icons.person, size: 40),
// //           ),

// //           const SizedBox(height: 20),

// //           const Text(
// //             'User Profile',
// //             style: TextStyle(
// //               fontSize: 20,
// //               fontWeight: FontWeight.w600,
// //             ),
// //           ),

// //           const SizedBox(height: 30),

// //           ListTile(
// //             leading: const Icon(Icons.logout, color: Colors.red),
// //             title: const Text(
// //               'Logout',
// //               style: TextStyle(color: Colors.red),
// //             ),
// //             onTap: () => _confirmLogout(context),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:user_app/user/data/respositories/user_profile_repository_impl.dart';
// import 'package:user_app/user/presentation/bloc/user_profile/user_profile_bloc.dart';
// import 'package:user_app/user/presentation/bloc/user_profile/user_profile_event.dart';
// import 'package:user_app/user/presentation/bloc/user_profile/user_profile_state.dart';
// import 'package:user_app/user/presentation/screens/edit_profile_screen.dart';

// import '../../domain/usecases/get_user_profile.dart';
// import '../../domain/usecases/update_user_name.dart';
// import '../../domain/usecases/update_profile_image.dart';

// import '../../data/data_resources/user_profile_remote_ds.dart';

// import 'user_login_screen.dart';

// class UserProfileScreen extends StatelessWidget {
//   const UserProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) {
//         final remoteDataSource = UserProfileRemoteDataSource();

//         final repository = UserProfileRepositoryImpl(
//           remoteDataSource,
//         );

//         return UserProfileBloc(
//           getUserProfile: GetUserProfile(repository),
//           updateUserName: UpdateUserName(repository),
//           updateProfileImage: UpdateProfileImage(repository),
//         )..add(LoadUserProfileEvent());
//       },
//       child: const _UserProfileView(),
//     );
//   }
// }

// class _UserProfileView extends StatefulWidget {
//   const _UserProfileView();

//   @override
//   State<_UserProfileView> createState() => _UserProfileViewState();
// }

// class _UserProfileViewState extends State<_UserProfileView> {
//   final ImagePicker _imagePicker = ImagePicker();

//   Future<void> _pickProfileImage() async {
//     final image = await _imagePicker.pickImage(
//       source: ImageSource.gallery,
//       imageQuality: 80,
//     );

//     if (image == null) return;

//     if (!mounted) return;

//     context.read<UserProfileBloc>().add(
//           UpdateProfileImageEvent(image.path),
//         );
//   }


//   Future<void> _confirmLogout() async {
//     final shouldLogout = await showDialog<bool>(
//       context: context,
//       barrierDismissible: false,
//       builder: (dialogContext) {
//         return AlertDialog(
//           title: const Text('Logout'),
//           content: const Text(
//             'Are you sure you want to logout?',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(dialogContext, false);
//               },
//               child: const Text('Cancel'),
//             ),
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(dialogContext, true);
//               },
//               child: const Text(
//                 'Logout',
//                 style: TextStyle(color: Colors.red),
//               ),
//             ),
//           ],
//         );
//       },
//     );

//     if (shouldLogout != true) return;

//     await FirebaseAuth.instance.signOut();

//     if (!mounted) return;

//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const UserLoginScreen(),
//       ),
//       (_) => false,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<UserProfileBloc, UserProfileState>(
//       listener: (context, state) {
//         if (state.status == UserProfileStatus.failure &&
//             state.error != null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(state.error!),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }

//         if (state.status == UserProfileStatus.success) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('Profile updated successfully'),
//             ),
//           );
//         }
//       },
//       builder: (context, state) {
//         if (state.status == UserProfileStatus.loading &&
//             state.name.isEmpty) {
//           return const Center(
//             child: CircularProgressIndicator(),
//           );
//         }

//         return SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 30),

//               // Profile picture
//               Center(
//                 child: Stack(
//                   children: [
//                     CircleAvatar(
//                       radius: 55,
//                       backgroundImage: state.photoUrl != null &&
//                               state.photoUrl!.isNotEmpty
//                           ? NetworkImage(state.photoUrl!)
//                           : null,
//                       child: state.photoUrl == null ||
//                               state.photoUrl!.isEmpty
//                           ? const Icon(
//                               Icons.person,
//                               size: 55,
//                             )
//                           : null,
//                     ),

//                     Positioned(
//                       right: 0,
//                       bottom: 0,
//                       child: GestureDetector(
//                         onTap: state.status == UserProfileStatus.loading
//                             ? null
//                             : _pickProfileImage,
//                         child: Container(
//                           padding: const EdgeInsets.all(9),
//                           decoration: const BoxDecoration(
//                             color: Colors.blue,
//                             shape: BoxShape.circle,
//                           ),
//                           child: const Icon(
//                             Icons.camera_alt,
//                             color: Colors.white,
//                             size: 20,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 25),

//               // Name
//               Center(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Flexible(
//                       child: Text(
//                         state.name.isEmpty
//                             ? 'User'
//                             : state.name,
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                  IconButton(
//   onPressed: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => BlocProvider.value(
//           value: context.read<UserProfileBloc>(),
//           child:  EditProfileScreen(),
//         ),
//       ),
//     );
//   },
//   icon: const Icon(
//     Icons.edit,
//     size: 20,
//   ),
// ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 8),

//               // Email
//               Center(
//                 child: Text(
//                   state.email,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.grey,
//                     fontSize: 14,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 35),

//               const Text(
//                 'Account',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),

//               const SizedBox(height: 10),

//               Card(
//                 child: Column(
//                   children: [
//                     ListTile(
//                       leading: const Icon(Icons.person_outline),
//                       title: const Text('Name'),
//                       subtitle: Text(
//                         state.name.isEmpty
//                             ? 'Not available'
//                             : state.name,
//                       ),
//                       trailing: const Icon(Icons.chevron_right),
//                      onTap: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (_) => BlocProvider.value(
//         value: context.read<UserProfileBloc>(),
//         child: const EditProfileScreen(),
//       ),
//     ),
//   );
// },
//                     ),

//                     const Divider(height: 1),

//                     ListTile(
//                       leading: const Icon(Icons.email_outlined),
//                       title: const Text('Email'),
//                       subtitle: Text(
//                         state.email.isEmpty
//                             ? 'Not available'
//                             : state.email,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 25),

//               // Logout
//               Card(
//                 child: ListTile(
//                   leading: const Icon(
//                     Icons.logout,
//                     color: Colors.red,
//                   ),
//                   title: const Text(
//                     'Logout',
//                     style: TextStyle(
//                       color: Colors.red,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   onTap: _confirmLogout,
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // Image upload indicator
//               if (state.status == UserProfileStatus.loading &&
//                   state.name.isNotEmpty)
//                 const Center(
//                   child: Padding(
//                     padding: EdgeInsets.all(10),
//                     child: CircularProgressIndicator(),
//                   ),
//                 ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:user_app/user/data/respositories/user_profile_repository_impl.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_bloc.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_event.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_state.dart';
import 'package:user_app/user/presentation/screens/edit_profile_screen.dart';

import '../../domain/usecases/get_user_profile.dart';
import '../../domain/usecases/update_user_name.dart';
import '../../domain/usecases/update_profile_image.dart';

import '../../data/data_resources/user_profile_remote_ds.dart';

import 'user_login_screen.dart';
import 'settings_screen.dart';

// ─── THEME (same palette as the home screen) ─────────────────────────
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);
const _danger = Color(0xFFE5484D);

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final remoteDataSource = UserProfileRemoteDataSource();
        final repository = UserProfileRepositoryImpl(remoteDataSource);

        return UserProfileBloc(
          getUserProfile: GetUserProfile(repository),
          updateUserName: UpdateUserName(repository),
          updateProfileImage: UpdateProfileImage(repository),
        )..add(LoadUserProfileEvent());
      },
      child: const _UserProfileView(),
    );
  }
}

class _UserProfileView extends StatefulWidget {
  const _UserProfileView();

  @override
  State<_UserProfileView> createState() => _UserProfileViewState();
}

class _UserProfileViewState extends State<_UserProfileView> {
  final ImagePicker _imagePicker = ImagePicker();

  // ───────────── actions ─────────────

  Future<void> _pickProfileImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;
    if (!mounted) return;

    context.read<UserProfileBloc>().add(UpdateProfileImageEvent(image.path));
  }

  void _openEditProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<UserProfileBloc>(),
          child: const EditProfileScreen(),
        ),
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Dialog(
        backgroundColor: _white,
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
                  color: _danger.withOpacity(0.08),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.logout_rounded,
                    color: _danger, size: 30),
              ),
              const SizedBox(height: 18),
              const Text(
                'Log out?',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'You will need to sign in again to book or manage appointments.',
                textAlign: TextAlign.center,
                style: TextStyle(color: _textMid, fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 26),
              Row(
                children: [
                  Expanded(
                    child: _DialogButton(
                      label: 'Cancel',
                      background: _bg,
                      textColor: _textMid,
                      onTap: () => Navigator.pop(dialogContext, false),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DialogButton(
                      label: 'Log out',
                      background: _danger,
                      textColor: Colors.white,
                      onTap: () => Navigator.pop(dialogContext, true),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (shouldLogout != true) return;

    await FirebaseAuth.instance.signOut();
    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const UserLoginScreen()),
      (_) => false,
    );
  }

  // ───────────── build ─────────────

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserProfileBloc, UserProfileState>(
      listener: (context, state) {
        if (state.status == UserProfileStatus.failure && state.error != null) {
          _showSnack(context, state.error!, isError: true);
        }
        if (state.status == UserProfileStatus.success) {
          _showSnack(context, 'Profile updated');
        }
      },
      builder: (context, state) {
        if (state.status == UserProfileStatus.loading && state.name.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: _primary),
          );
        }

        final isUploading =
            state.status == UserProfileStatus.loading && state.name.isNotEmpty;

        return ColoredBox(
          color: _bg,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 120),
            child: Column(
              children: [
                _header(state, isUploading),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      _editProfileButton(),
                      const SizedBox(height: 26),
                      _sectionLabel('Account'),
                      _menuGroup([
                        _MenuItem(
                          icon: Icons.person_outline_rounded,
                          title: 'Personal information',
                          subtitle: state.name.isEmpty
                              ? 'Add your name'
                              : state.name,
                          onTap: _openEditProfile,
                        ),
                        _MenuItem(
                          icon: Icons.mail_outline_rounded,
                          title: 'Email address',
                          subtitle:
                              state.email.isEmpty ? 'Not available' : state.email,
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _sectionLabel('Activity'),
                      _menuGroup([
                        _MenuItem(
                          icon: Icons.calendar_month_outlined,
                          title: 'My appointments',
                          subtitle: 'View and manage bookings',
                          onTap: () {}, // TODO: navigate
                        ),
                        _MenuItem(
                          icon: Icons.favorite_border_rounded,
                          title: 'Saved doctors',
                          subtitle: 'Your favourite doctors',
                          onTap: () {}, // TODO: navigate
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _sectionLabel('Preferences'),
                  _menuGroup([
            _MenuItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              subtitle: 'Notifications, privacy and support',
              onTap: () {
                Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SettingsScreen(),
          ),
                );
              },
            ),
          ]),
                      // const SizedBox(height: 28),
                      // _logoutButton(),
                      const SizedBox(height: 18),
                      const Center(
                        child: Text(
                          'Medivo',
                          style: TextStyle(
                            color: _textLight,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.4,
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
      },
    );
  }

  // ───────────── header ─────────────

  Widget _header(UserProfileState state, bool isUploading) {
    final hasPhoto = state.photoUrl != null && state.photoUrl!.isNotEmpty;
    final initial = state.name.isNotEmpty ? state.name[0].toUpperCase() : 'U';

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
          // soft decorative circles
          Positioned(
            top: -50,
            right: -40,
            child: _glow(170, 0.10),
          ),
          Positioned(
            bottom: -60,
            left: -50,
            child: _glow(150, 0.08),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Avatar with ring + camera badge
                  Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.35),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: CircleAvatar(
                            radius: 52,
                            backgroundColor: _primaryLight,
                            backgroundImage:
                                hasPhoto ? NetworkImage(state.photoUrl!) : null,
                            child: hasPhoto
                                ? (isUploading
                                    ? Container(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.black.withOpacity(0.35),
                                        ),
                                        child: const Center(
                                          child: SizedBox(
                                            width: 26,
                                            height: 26,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      )
                                    : null)
                                : isUploading
                                    ? const SizedBox(
                                        width: 26,
                                        height: 26,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: _primary,
                                        ),
                                      )
                                    : Text(
                                        initial,
                                        style: const TextStyle(
                                          color: _primaryDark,
                                          fontSize: 38,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                          ),
                        ),
                      ),
                      // Positioned(
                      //   right: 2,
                      //   bottom: 2,
                      //   child: GestureDetector(
                      //     onTap: isUploading ? null : _pickProfileImage,
                      //     child: Container(
                      //       padding: const EdgeInsets.all(9),
                      //       decoration: BoxDecoration(
                      //         color: Colors.white,
                      //         shape: BoxShape.circle,
                      //         boxShadow: [
                      //           BoxShadow(
                      //             color: Colors.black.withOpacity(0.15),
                      //             blurRadius: 10,
                      //             offset: const Offset(0, 3),
                      //           ),
                      //         ],
                      //       ),
                      //       child: const Icon(
                      //         Icons.camera_alt_rounded,
                      //         color: _primaryDark,
                      //         size: 18,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Text(
                    state.name.isEmpty ? 'User' : state.name,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (state.email.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: Colors.white.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.mail_outline_rounded,
                              color: Colors.white, size: 14),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              state.email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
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

  // ───────────── edit button ─────────────

  Widget _editProfileButton() {
    return Transform.translate(
      offset: const Offset(0, -22),
      child: GestureDetector(
        onTap: _openEditProfile,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: _white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: _primary.withOpacity(0.18),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.edit_outlined, color: _primaryDark, size: 18),
              SizedBox(width: 8),
              Text(
                'Edit profile',
                style: TextStyle(
                  color: _primaryDark,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────────── sections ─────────────

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          color: _textDark,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _menuGroup(List<_MenuItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Column(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              _menuTile(items[i]),
              if (i != items.length - 1)
                const Padding(
                  padding: EdgeInsets.only(left: 74),
                  child: Divider(height: 1, thickness: 1, color: _divider),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _menuTile(_MenuItem item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _primaryLight,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: _primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: _textDark,
                        fontWeight: FontWeight.w600,
                        fontSize: 14.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _textLight,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
              if (item.onTap != null)
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: _bg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.chevron_right_rounded,
                      color: _textLight, size: 20),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _logoutButton() {
  //   return GestureDetector(
  //     onTap: _confirmLogout,
  //     child: Container(
  //       width: double.infinity,
  //       padding: const EdgeInsets.symmetric(vertical: 16),
  //       decoration: BoxDecoration(
  //         color: _danger.withOpacity(0.06),
  //         borderRadius: BorderRadius.circular(18),
  //         border: Border.all(color: _danger.withOpacity(0.2)),
  //       ),
  //       child: const Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Icon(Icons.logout_rounded, color: _danger, size: 20),
  //           SizedBox(width: 10),
  //           Text(
  //             'Log out',
  //             style: TextStyle(
  //               color: _danger,
  //               fontWeight: FontWeight.w700,
  //               fontSize: 15,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  void _showSnack(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 90),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          backgroundColor: isError ? _danger : _textDark,
          content: Text(message),
        ),
      );
  }
}

// ───────────── small helpers ─────────────

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });
}

class _DialogButton extends StatelessWidget {
  final String label;
  final Color background;
  final Color textColor;
  final VoidCallback onTap;

  const _DialogButton({
    required this.label,
    required this.background,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}