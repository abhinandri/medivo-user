// import 'package:flutter/material.dart';
// import 'package:user_app/user/presentation/screens/booking_screen.dart';

// class DoctorDetailsScreen extends StatelessWidget {
//   final Map<String, dynamic> doctorData;

//   const DoctorDetailsScreen({super.key, required this.doctorData});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FD),
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text('Doctor Details'),
//         backgroundColor: const Color(0xFF00C8FF),
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // 🔥 TOP PROFILE SECTION
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 30),
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Color(0xFF00C8FF), Color(0xFF0099CC)],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(28),
//                   bottomRight: Radius.circular(28),
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   const CircleAvatar(
//                     radius: 52,
//                     backgroundColor: Colors.white,
//                     child: Icon(
//                       Icons.person,
//                       size: 60,
//                       color: Color(0xFF00C8FF),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     doctorData['name'] ?? '',
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     doctorData['departmentName'] ?? '',
//                     style: const TextStyle(color: Colors.white70, fontSize: 14),
//                   ),

//                 ],
//               ),
//             ),

//             // 📄 DETAILS CARD
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _infoTile(
//                     icon: Icons.badge_outlined,
//                     title: 'Experience',
//                     value: '${doctorData['experience']} years',
//                   ),
//                   _infoTile(
//                     icon: Icons.phone_outlined,
//                     title: 'Phone',
//                     value: doctorData['phone'] ?? '',
//                   ),
//                   _infoTile(
//                     icon:Icons.currency_rupee,
//                     title: 'Consultation Fee',
//                     value: "₹${doctorData['consultationFee']}"),

//                   const SizedBox(height: 20),

//                   const Text(
//                     'About Doctor',
//                     style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 8),
//                   ///
//                   const SizedBox(height: 20),

// const Text(
//   'Languages',
//   style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
// ),

// const SizedBox(height: 10),

// Wrap(
//   spacing: 8,
//   runSpacing: 8,
//   children: (doctorData['languages'] as List<dynamic>? ?? [])
//       .map((lang) => Chip(
//             label: Text(lang.toString()),
//             backgroundColor: const Color(0xFFE0F7FF),
//           ))
//       .toList(),
// ),
// ///
// const SizedBox(height: 20),

// const Text(
//   'Qualifications',
//   style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
// ),

// const SizedBox(height: 10),

// Column(
//   children: (doctorData['qualifications'] as List<dynamic>? ?? []).map((q) {
//     final qualification = q as Map<String, dynamic>;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           const Icon(Icons.school, color: Color(0xFF00C8FF)),
//           const SizedBox(width: 12),

//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   qualification['degree'] ?? '',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),

//                 Text(qualification['college'] ?? ''),

//                 Text(
//                   "Year: ${qualification['year']}",
//                   style: const TextStyle(color: Colors.grey),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }).toList(),
// ),

//                   Container(
//                     padding: const EdgeInsets.all(14),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(14),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.05),
//                           blurRadius: 10,
//                           offset: const Offset(0, 6),
//                         ),
//                       ],
//                     ),
//                     child: Text(
//                     doctorData['about'] ?? '',
//                       style: const TextStyle(
//                         color: Colors.black87,
//                         height: 1.4,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 30),

//                   // 🔥 BOOK BUTTON
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       top: 164,
//                       left: 8,
//                       right: 8,
//                       bottom: 8,
//                     ),
//                     child: SizedBox(
//                       width: double.infinity,
//                       height: 56,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF00C8FF),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           elevation: 6,
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => BookingScreen(
//                                 doctorData:doctorData

//                               ),
//                             ),
//                           );
//                         },
//                         child: const Text(
//                           'Book Appointment',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             letterSpacing: 0.5,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ================= INFO TILE =================

// Widget _infoTile({
//   required IconData icon,
//   required String title,
//   required String value,
// }) {
//   return Padding(
//     padding: const EdgeInsets.only(bottom: 12),
//     child: Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 10,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: const Color(0xFF00C8FF)),
//           const SizedBox(width: 10),
//           Text('$title: ', style: const TextStyle(fontWeight: FontWeight.w600)),
//           Expanded(child: Text(value)),
//         ],
//       ),
//     ),
//   );
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:user_app/user/presentation/screens/booking_screen.dart';
import 'package:user_app/user/presentation/screens/review_screen.dart';

// ─── THEME (matches UserHomeScreen) ─────────────────────────────────
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _bg = Color(0xFFF4F9FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);
const _gold = Color(0xFFFFB300);

class DoctorDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> doctorData;
  Stream<double> _getDoctorRating() {
    return FirebaseFirestore.instance
        .collection('doctors')
        .doc(doctorData['id'])
        .collection('reviews')
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) {
            return 0.0;
          }

          double total = 0;

          for (var doc in snapshot.docs) {
            total += (doc['rating'] ?? 0).toDouble();
          }

          return total / snapshot.docs.length;
        });
  }

  const DoctorDetailsScreen({super.key, required this.doctorData});

  @override
  Widget build(BuildContext context) {
    final languages = (doctorData['languages'] as List<dynamic>? ?? []);
    final qualifications =
        (doctorData['qualifications'] as List<dynamic>? ?? []);

    return Scaffold(
      backgroundColor: _bg,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _heroHeader(context),
                const SizedBox(height: 56), // room for floating stats card
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 130),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _reviewButton(context),

                      const SizedBox(height: 26),

                      _sectionTitle('About Doctor'),
                      const SizedBox(height: 10),
                      _aboutCard(),
                      const SizedBox(height: 26),
                      _sectionTitle('Languages'),
                      const SizedBox(height: 12),
                      _languagesWrap(languages),
                      const SizedBox(height: 26),
                      _sectionTitle('Qualifications'),
                      const SizedBox(height: 12),
                      _qualificationsList(qualifications),
                      const SizedBox(height: 26),
                      _contactCard(),
                      const SizedBox(height: 26),

                      _sectionTitle('Reviews'),

                      const SizedBox(height: 12),

                      _reviewsSection(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          _topNavBar(context),
          _bookingBar(context),
        ],
      ),
    );
  }

  //review section
  Widget _reviewsSection() {
    final doctorId = doctorData['id'];

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('doctors')
          .doc(doctorId)
          .collection('reviews')
          .orderBy('createdAt', descending: true)
          .snapshots(),

      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              "No reviews yet",
              style: TextStyle(color: _textMid),
            ),
          );
        }

        final reviews = snapshot.data!.docs;

        return Column(
          children: reviews.map((doc) {
            final data = doc.data() as Map<String, dynamic>;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: _white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: _divider),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: _gold, size: 20),

                      const SizedBox(width: 5),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    data['comment'] ?? '',
                    style: const TextStyle(color: _textMid),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // ════════════════════════════════════════
  //  TOP NAV (transparent floating back button)
  // ════════════════════════════════════════
  Widget _topNavBar(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _glassIconBtn(
              icon: Icons.arrow_back_ios_new_rounded,
              onTap: () => Navigator.pop(context),
            ),
            _glassIconBtn(icon: Icons.favorite_border_rounded, onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _glassIconBtn({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.22),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withOpacity(0.4)),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  // ════════════════════════════════════════
  //  HERO HEADER
  // ════════════════════════════════════════
  Widget _heroHeader(BuildContext context) {
    // final rating = (doctorData['rating'] ?? 0).toString();
    final imageUrl = (doctorData['profileImageUrl'] ?? '').toString();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 46),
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
            clipBehavior: Clip.none,
            children: [
              // decorative soft circles
              Positioned(
                top: -30,
                right: -40,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                top: 60,
                left: -30,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.06),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Column(
                children: [
                  const SizedBox(height: 74),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 108,
                        height: 108,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.6),
                            width: 2.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white,
                          backgroundImage: imageUrl.isNotEmpty
                              ? NetworkImage(imageUrl)
                              : null,
                          child: imageUrl.isEmpty
                              ? const Icon(
                                  Icons.person,
                                  size: 54,
                                  color: _primary,
                                )
                              : null,
                        ),
                        // child: CircleAvatar(
                        //   radius: 50,
                        //   backgroundColor: Colors.white,
                        //   backgroundImage: doctorData['photoUrl'] != null
                        //       ? NetworkImage(doctorData['photoUrl'])
                        //       : null,
                        //   child: doctorData['photoUrl'] == null
                        //       ? const Icon(
                        //           Icons.person,
                        //           size: 54,
                        //           color: _primary,
                        //         )
                        //       : null,
                        // ),
                      ),
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: _primaryDark, width: 1.5),
                          ),
                          child: const Icon(
                            Icons.verified_rounded,
                            color: _primary,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    doctorData['name'] ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      doctorData['departmentName'] ?? '',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // const Icon(Icons.star_rounded, color: _gold, size: 16),
                      const SizedBox(width: 3),
                      // Text(
                      //   '$rating rating',
                      //   style: const TextStyle(
                      //     color: Colors.white70,
                      //     fontSize: 12,
                      //     fontWeight: FontWeight.w500,
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        // Floating stats card, overlapping the header bottom edge
        Positioned(
          left: 20,
          right: 20,
          bottom: -46,
          child: StreamBuilder<double>(
            stream: _getDoctorRating(),
            builder: (context, snapshot) {
              final rating = snapshot.data ?? 0.0;

              return _floatingStatsCard(
                rating == 0 ? "New" : rating.toStringAsFixed(1),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _floatingStatsCard(String rating) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: _primaryDark.withOpacity(0.15),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _statItem(
              Icons.badge_outlined,
              '${doctorData['experience'] ?? '-'}',
              'Years Exp.',
            ),
          ),
          _statDivider(),
          Expanded(
            child: _statItem(
              Icons.star_rounded,
              rating,
              'Rating',
              iconColor: _gold,
            ),
          ),
          _statDivider(),
          Expanded(
            child: _statItem(
              Icons.currency_rupee_rounded,
              '${doctorData['consultationFee'] ?? '-'}',
              'Fee',
            ),
          ),
        ],
      ),
    );
  }

  Widget _statDivider() => Container(width: 1, height: 34, color: _divider);

  Widget _statItem(
    IconData icon,
    String value,
    String label, {
    Color iconColor = _primary,
  }) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: _textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            color: _textLight,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════
  //  SECTION TITLE
  // ════════════════════════════════════════
  Widget _reviewButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint(doctorData.toString());
        debugPrint("Sending Doctor ID: ${doctorData['id']}");

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ReviewScreen(
              doctorId: doctorData['id'] ?? '',
              doctorName: doctorData['name'] ?? 'doctor',
            ),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: _primaryLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _primary.withOpacity(0.3)),
        ),

        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star_rate_rounded, color: _gold),

            SizedBox(width: 8),

            Text(
              "Write a Review",
              style: TextStyle(
                color: _primaryDark,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16.5,
        fontWeight: FontWeight.w800,
        color: _textDark,
        letterSpacing: 0.1,
      ),
    );
  }

  // ════════════════════════════════════════
  //  ABOUT CARD
  // ════════════════════════════════════════
  Widget _aboutCard() {
    final about = doctorData['about'] ?? '';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _divider),
      ),
      child: Text(
        about.isNotEmpty
            ? about
            : 'No additional information provided by the doctor yet.',
        style: const TextStyle(color: _textMid, height: 1.6, fontSize: 13.5),
      ),
    );
  }

  // ════════════════════════════════════════
  //  LANGUAGES
  // ════════════════════════════════════════
  Widget _languagesWrap(List<dynamic> languages) {
    if (languages.isEmpty) {
      return const Text(
        'Not specified',
        style: TextStyle(color: _textLight, fontSize: 13),
      );
    }
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: languages.map((lang) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: _primaryLight,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _primary.withOpacity(0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.translate_rounded,
                size: 14,
                color: _primaryDark,
              ),
              const SizedBox(width: 6),
              Text(
                lang.toString(),
                style: const TextStyle(
                  color: _primaryDark,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ════════════════════════════════════════
  //  QUALIFICATIONS (timeline style)
  // ════════════════════════════════════════
  Widget _qualificationsList(List<dynamic> qualifications) {
    if (qualifications.isEmpty) {
      return const Text(
        'Not specified',
        style: TextStyle(color: _textLight, fontSize: 13),
      );
    }
    return Column(
      children: List.generate(qualifications.length, (i) {
        final q = qualifications[i] as Map<String, dynamic>;
        final isLast = i == qualifications.length - 1;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: _primaryLight,
                      shape: BoxShape.circle,
                      border: Border.all(color: _primary.withOpacity(0.3)),
                    ),
                    child: const Icon(
                      Icons.school_rounded,
                      color: _primaryDark,
                      size: 18,
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: _divider,
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(bottom: isLast ? 0 : 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: _divider),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q['degree'] ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          color: _textDark,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        q['college'] ?? '',
                        style: const TextStyle(color: _textMid, fontSize: 12.5),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: _bg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${q['year'] ?? ''}',
                          style: const TextStyle(
                            color: _textLight,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ════════════════════════════════════════
  //  CONTACT CARD
  // ════════════════════════════════════════
  Widget _contactCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _divider),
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
            child: const Icon(Icons.phone_outlined, color: _primary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Phone',
                  style: TextStyle(color: _textLight, fontSize: 11.5),
                ),
                Text(
                  doctorData['phone'] ?? '-',
                  style: const TextStyle(
                    color: _textDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.chevron_right, color: _textLight, size: 18),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  STICKY BOOKING BAR
  // ════════════════════════════════════════
  Widget _bookingBar(BuildContext context) {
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
                    'Consultation Fee',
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BookingScreen(doctorData: doctorData),
                      ),
                    );
                  },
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
                          color: _primary.withOpacity(0.35),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Book Appointment',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14.5,
                            letterSpacing: 0.2,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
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
