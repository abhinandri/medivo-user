// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:image_picker/image_picker.dart';

// import 'package:user_app/user/presentation/bloc/user_profile/user_profile_bloc.dart';
// import 'package:user_app/user/presentation/bloc/user_profile/user_profile_event.dart';
// import 'package:user_app/user/presentation/bloc/user_profile/user_profile_state.dart';
// class EditProfileScreen extends StatefulWidget {
//   const EditProfileScreen({super.key});

//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }

// class _EditProfileScreenState extends State<EditProfileScreen> {
//     late final TextEditingController _nameController;
//     final ImagePicker _imagePicker = ImagePicker();
//   @override
//   void initState() {
//     super.initState();

//     final state = context.read<UserProfileBloc>().state;

//     _nameController = TextEditingController(
//       text: state.name,
//     );
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     super.dispose();
//   }

//   Future<void> _pickProfileImage() async {
//   final image = await _imagePicker.pickImage(
//     source: ImageSource.gallery,
//     imageQuality: 80,
//   );

//   if (image == null) return;

//   if (!mounted) return;

//   context.read<UserProfileBloc>().add(
//         UpdateProfileImageEvent(image.path),
//       );
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Edit Profile'),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             const SizedBox(height: 20),

//             // Profile image
//             Stack(
//               children: [
//              BlocBuilder<UserProfileBloc, UserProfileState>(
//   builder: (context, state) {
//     return CircleAvatar(
//       radius: 60,
//       backgroundImage: state.photoUrl != null &&
//               state.photoUrl!.isNotEmpty
//           ? NetworkImage(state.photoUrl!)
//           : null,
//       child: state.photoUrl == null ||
//               state.photoUrl!.isEmpty
//           ? const Icon(
//               Icons.person,
//               size: 60,
//             )
//           : null,
//     );
//   },
// ),
//                 Positioned(
//   right: 0,
//   bottom: 0,
//   child: GestureDetector(
//     onTap: _pickProfileImage,
//     child: Container(
//       padding: const EdgeInsets.all(8),
//       decoration: const BoxDecoration(
//         color: Colors.blue,
//         shape: BoxShape.circle,
//       ),
//       child: const Icon(
//         Icons.camera_alt,
//         color: Colors.white,
//         size: 20,
//       ),
//     ),
//   ),
// ),
//               ],
//             ),

//             const SizedBox(height: 35),

//             // Name
//             const Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Name',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 8),

//             TextField(
//   controller: _nameController,
//   textCapitalization: TextCapitalization.words,
//   decoration: const InputDecoration(
//     hintText: 'Enter your name',
//     border: OutlineInputBorder(),
//   ),
// ),

//             const SizedBox(height: 20),

//             // Email
//             const Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Email',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 8),

//           BlocBuilder<UserProfileBloc, UserProfileState>(
//   builder: (context, state) {
//     return TextField(
//       readOnly: true,
//       controller: TextEditingController(
//         text: state.email,
//       ),
//       decoration: const InputDecoration(
//         border: OutlineInputBorder(),
//       ),
//     );
//   },
// ),

//             const SizedBox(height: 35),

//             // Save button
//          SizedBox(
//   width: double.infinity,
//   height: 50,
//   child: ElevatedButton(
//     onPressed: () {
//       final name = _nameController.text.trim();

//       if (name.isEmpty) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Name cannot be empty'),
//           ),
//         );
//         return;
//       }

//       context.read<UserProfileBloc>().add( 
//             UpdateUserNameEvent(name),
//           );
//     },
//     child: const Text(
//       'Save Changes',
//       style: TextStyle(
//         fontSize: 16,
//         fontWeight: FontWeight.w600,
//       ),
//     ),
//   ),
// ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import 'package:user_app/user/presentation/bloc/user_profile/user_profile_bloc.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_event.dart';
import 'package:user_app/user/presentation/bloc/user_profile/user_profile_state.dart';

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

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();

    final state = context.read<UserProfileBloc>().state;

    _nameController = TextEditingController(text: state.name);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickProfileImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    if (!mounted) return;

    context.read<UserProfileBloc>().add(
          UpdateProfileImageEvent(image.path),
        );
  }

  void _saveChanges() {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          backgroundColor: _textDark,
          content: const Text('Name cannot be empty'),
        ),
      );
      return;
    }

    context.read<UserProfileBloc>().add(
          UpdateUserNameEvent(name),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 40),
        child: Column(
          children: [
            _header(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Transform.translate(
                    offset: const Offset(0, -26),
                    child: _formCard(),
                  ),
                  const SizedBox(height: 4),
                  _saveButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────── header (back button + title + avatar) ─────────────

  Widget _header() {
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
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 56),
              child: Column(
                children: [
                  Row(
                    children: [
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
                      const Text(
                        'Edit profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _avatar(),
                  const SizedBox(height: 14),
                  const Text(
                    'Change photo',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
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

  Widget _avatar() {
    return Stack(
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
            child: BlocBuilder<UserProfileBloc, UserProfileState>(
              builder: (context, state) {
                final hasPhoto =
                    state.photoUrl != null && state.photoUrl!.isNotEmpty;
                final isUploading = state.status == UserProfileStatus.loading;
                final initial =
                    state.name.isNotEmpty ? state.name[0].toUpperCase() : 'U';

                return CircleAvatar(
                  radius: 54,
                  backgroundColor: _primaryLight,
                  backgroundImage:
                      hasPhoto ? NetworkImage(state.photoUrl!) : null,
                  child: isUploading
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: hasPhoto
                                ? Colors.black.withOpacity(0.35)
                                : Colors.transparent,
                          ),
                          child: Center(
                            child: SizedBox(
                              width: 26,
                              height: 26,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: hasPhoto ? Colors.white : _primary,
                              ),
                            ),
                          ),
                        )
                      : (hasPhoto
                          ? null
                          : Text(
                              initial,
                              style: const TextStyle(
                                color: _primaryDark,
                                fontSize: 40,
                                fontWeight: FontWeight.w800,
                              ),
                            )),
                );
              },
            ),
          ),
        ),
        Positioned(
          right: 2,
          bottom: 2,
          child: GestureDetector(
            onTap: _pickProfileImage,
            child: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.camera_alt_rounded,
                color: _primaryDark,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ───────────── form card ─────────────

  Widget _formCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: _primary.withOpacity(0.14),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _fieldLabel('Name'),
          const SizedBox(height: 8),
          TextField(
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
            style: const TextStyle(
              color: _textDark,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            cursorColor: _primary,
            decoration: _inputDecoration(
              hint: 'Enter your name',
              icon: Icons.person_outline_rounded,
            ),
          ),
          const SizedBox(height: 22),
          _fieldLabel('Email'),
          const SizedBox(height: 8),
          BlocBuilder<UserProfileBloc, UserProfileState>(
            builder: (context, state) {
              return Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                decoration: BoxDecoration(
                  color: _bg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _divider),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.mail_outline_rounded,
                        color: _textLight, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        state.email.isEmpty ? 'Not available' : state.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _textMid,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Icon(Icons.lock_outline_rounded,
                        color: _textLight, size: 16),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.only(left: 4),
            child: Text(
              'Your email is linked to your account and can\u2019t be changed here.',
              style: TextStyle(color: _textLight, fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: _textDark,
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: _textLight,
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(icon, color: _primary, size: 20),
      filled: true,
      fillColor: _bg,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      enabledBorder: border(_divider),
      focusedBorder: border(_primary, 1.6),
      border: border(_divider),
    );
  }

  // ───────────── save button ─────────────

  Widget _saveButton() {
    return BlocBuilder<UserProfileBloc, UserProfileState>(
      builder: (context, state) {
        final isLoading = state.status == UserProfileStatus.loading;

        return GestureDetector(
          onTap: _saveChanges,
          child: Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_primary, _primaryDark],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: _primary.withOpacity(0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: Colors.white,
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_rounded,
                            color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Save changes',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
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
}