// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:user_app/user/presentation/widgets/top_doctors_tile.dart';

// class TopDoctorsSection extends StatelessWidget {
//   const TopDoctorsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Top Doctors',
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//         ),
//         const SizedBox(height: 12),
//         StreamBuilder<QuerySnapshot>(
//           stream: FirebaseFirestore.instance
//               .collection('doctors')
//               .where('status', isEqualTo: 'approved')
//               .limit(5)
//               .snapshots(),
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator());
//             }

//             if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//               return const Center(child: Text('No doctors found'));
//             }

//             final doctors = snapshot.data!.docs;

//             return Column(
//               children: doctors.map((doc) {
//                 final data = doc.data() as Map<String, dynamic>;
//                 return TopDoctorTile(data: data);
//               }).toList(),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:user_app/user/presentation/screens/doctor_details_screen.dart';

// ─── THEME (keep in sync with user_home_screen.dart) ────────────────
const _primary = Color(0xFF00C2E8);
const _primaryDark = Color(0xFF0090C8);
const _primaryLight = Color(0xFFE0F7FF);
const _white = Colors.white;
const _textDark = Color(0xFF0D1B2E);
const _textMid = Color(0xFF4A6080);
const _textLight = Color(0xFF9BB5CC);
const _divider = Color(0xFFE4EEF7);

class TopDoctorsSection extends StatelessWidget {
  const TopDoctorsSection({super.key});

  @override
  Widget build(BuildContext context) {
    // NOTE: section title + "View All" header is handled by the parent
    // (_sectionHeader in user_home_screen.dart), so this widget only
    // renders the horizontal card list now — no need to duplicate the
    // "Top Doctors" title here.
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('doctors')
          .where('status', isEqualTo: 'approved')
          .limit(6)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _shimmerList();
        }

        if (snapshot.hasError) {
          return const Text(
            'Failed to load doctors',
            style: TextStyle(color: Colors.red),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return _emptyState();
        }

        final docs = snapshot.data!.docs;

        return SizedBox(
          height: 172,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: docs.length,
            separatorBuilder: (_, __) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              return _doctorCard(context, docs[index].id, data);
            },
          ),
        );
      },
    );
  }

  Widget _doctorCard(BuildContext context, String doctorId, Map<String, dynamic> data) {
    final name = (data['name'] ?? '').toString();
    final department = (data['departmentName'] ?? '').toString();
    final experience = (data['experience'] ?? '').toString();
    final fee = (data['consultationFee'] as num?)?.toDouble() ?? 0.0;
    final photoUrl = (data['profileImageUrl'] ?? '').toString();

    void openDoctor() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DoctorDetailsScreen(doctorData: data),
        ),
      );
    }

    return GestureDetector(
      onTap: openDoctor,
      child: Container(
      width: 190,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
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
  decoration: const BoxDecoration(
    color: _primaryLight,
    shape: BoxShape.circle,
  ),
  child: ClipOval(
    child: photoUrl.isNotEmpty
        ? Image.network(
            photoUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return const Icon(
                Icons.person,
                color: _primary,
                size: 24,
              );
            },
          )
        : const Icon(
            Icons.person,
            color: _primary,
            size: 24,
          ),
  ),
),
              // Container(
              //   width: 46,
              //   height: 46,
              //   decoration: BoxDecoration(
              //     color: _primaryLight,
              //     shape: BoxShape.circle,
              //     image: photoUrl.isNotEmpty
              //         ? DecorationImage(
              //             image: NetworkImage(photoUrl),
              //             fit: BoxFit.cover,
              //           )
              //         : null,
              //   ),
              //   child: photoUrl.isEmpty
              //       ? const Icon(Icons.person, color: _primary, size: 24)
              //       : null,
              // ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _textDark,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      department,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _textLight,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _infoChip(Icons.work_history_outlined, _experienceLabel(experience)),
              const SizedBox(width: 6),
              _infoChip(Icons.currency_rupee_rounded, fee.toStringAsFixed(0)),
            ],
          ),
          const Spacer(),
          GestureDetector(
            // TODO: if you add a dedicated booking screen later, point
            // this at that instead — for now it opens the doctor's
            // profile, same as the old TopDoctorTile did.
            onTap: openDoctor,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_primary, _primaryDark],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Book Appointment',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: _primaryLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _primaryDark, size: 12),
          const SizedBox(width: 3),
          Text(
            label,
            style: const TextStyle(
              color: _primaryDark,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  String _experienceLabel(String experience) {
    if (experience.isEmpty) return '—';
    final asNum = num.tryParse(experience);
    return asNum != null ? '${experience}yr' : experience;
  }

  Widget _shimmerList() {
    return SizedBox(
      height: 172,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, __) => Container(
          width: 190,
          decoration: BoxDecoration(
            color: _divider,
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Text(
          'No doctors found',
          style: TextStyle(color: _textMid),
        ),
      ),
    );
  }
}