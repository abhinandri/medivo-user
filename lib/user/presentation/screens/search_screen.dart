
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:user_app/user/presentation/screens/doctor_details_screen.dart';
// import '../bloc/doctor_bloc.dart';
// import '../bloc/doctor_event.dart';
// import '../bloc/doctor_state.dart';

// class SearchScreen extends StatelessWidget {
//   const SearchScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F9FF),
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text("Search Doctors"),
//         backgroundColor: const Color(0xFF00C8FF),
//         foregroundColor: Colors.white,
//       ),
//       body: Column(
//         children: [
//           // 🔍 SEARCH FIELD
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: TextField(
//               autofocus: true,
//               decoration: InputDecoration(
//                 hintText: "Search doctors or specialties...",
//                 prefixIcon: const Icon(Icons.search),

//                 // 🎯 FILTER ICON
//                 suffixIcon: IconButton(
//                   icon: const Icon(Icons.tune),
//                   onPressed: () => _openFilterBottomSheet(context),
//                 ),

//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//               onChanged: (value) {
//                 context.read<DoctorBloc>().add(
//                       SearchDoctorsEvent(value),
//                     );
//               },
//             ),
//           ),

//           // 📋 RESULTS
//           Expanded(
//             child: BlocBuilder<DoctorBloc, DoctorState>(
//               builder: (context, state) {
//                 // ⏳ loading
//                 if (state.isLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 // 🚫 empty
//                 if (state.filteredDoctors.isEmpty) {
//                   return const Center(child: Text("No doctors found"));
//                 }

//                 // ✅ list
//                 return ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   itemCount: state.filteredDoctors.length,
//                   itemBuilder: (context, index) {
//                     final doctor = state.filteredDoctors[index];

//                   return Card(
//   margin: const EdgeInsets.only(bottom: 12),
//   child: ListTile(
//     onTap: () {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => DoctorDetailsScreen(
//           doctorData: {
//   "name": doctor.name,
//   "departmentName": doctor.departmentName,
//   "experience": doctor.experience,
//   "consultationFee": doctor.consultationFee,
//   "phone": doctor.phoneNumber.toString(),
//   "languages": doctor.languages,
//   "qualifications": doctor.qualifications,
// },
//           ),
//         ),
//       );
//     },
//     leading: const CircleAvatar(
//       child: Icon(Icons.person),
//     ),
//     title: Text(doctor.name),
//     subtitle: Text(
//       "${doctor.departmentName} • ₹${doctor.consultationFee}",
//     ),
//   ),
// );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// ////////////////////////////////////////////////////////////
// /// 🔥 FILTER BOTTOM SHEET
// ////////////////////////////////////////////////////////////

// void _openFilterBottomSheet(BuildContext context) {
//   final bloc = context.read<DoctorBloc>();

//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//     ),
//     builder: (_) {
//       // 🧠 LOCAL STATE FOR SELECTION
//       Set<String> tempDepartments = {...bloc.state.selectedDepartments};
//       double? tempFee = bloc.state.maxFee;

//       return StatefulBuilder(
//         builder: (context, setState) {
//           return SafeArea(
//             child: DraggableScrollableSheet(
//               expand: false,
//               initialChildSize: 0.6,
//               maxChildSize: 0.9,
//               minChildSize: 0.4,
//               builder: (context, scrollController) {
//                 return SingleChildScrollView(
//                   controller: scrollController,
//                   child: Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // 🔹 DRAG HANDLE
//                         Center(
//                           child: Container(
//                             width: 40,
//                             height: 4,
//                             margin: const EdgeInsets.only(bottom: 16),
//                             decoration: BoxDecoration(
//                               color: Colors.grey.shade300,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                         ),

//                         // 🔹 TITLE ROW WITH CLEAR
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               "Filter Doctors",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),

//                             // 🧹 CLEAR BUTTON
//                             TextButton(
//                               onPressed: () {
//                                 setState(() {
//                                   tempDepartments.clear();
//                                   tempFee = null;
//                                 });
//                               },
//                               child: const Text("Clear"),
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 20),

//                         //////////////////////////////////////////////////////
//                         // 🧠 SPECIALITY
//                         //////////////////////////////////////////////////////
//                         const Text(
//                           "Speciality",
//                           style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                           ),
//                         ),

//                         const SizedBox(height: 12),

//                         Wrap(
//                           spacing: 8,
//                           runSpacing: 8,
//                           children: [
//                             _filterChip(
//                               label: "Neurology",
//                               selected:
//                                   tempDepartments.contains("Neurology"),
//                               onTap: () {
//                                 setState(() {
//                                   if (tempDepartments
//                                       .contains("Neurology")) {
//                                     tempDepartments.remove("Neurology");
//                                   } else {
//                                     tempDepartments.add("Neurology");
//                                   }
//                                 });
//                               },
//                             ),
//                             _filterChip(
//                               label: "Cardiology",
//                               selected:
//                                   tempDepartments.contains("Cardiology"),
//                               onTap: () {
//                                 setState(() {
//                                   if (tempDepartments
//                                       .contains("Cardiology")) {
//                                     tempDepartments.remove("Cardiology");
//                                   } else {
//                                     tempDepartments.add("Cardiology");
//                                   }
//                                 });
//                               },
//                             ),
//                             _filterChip(
//                               label: "Orthopedic",
//                               selected:
//                                   tempDepartments.contains("Orthopedic"),
//                               onTap: () {
//                                 setState(() {
//                                   if (tempDepartments
//                                       .contains("Orthopedic")) {
//                                     tempDepartments.remove("Orthopedic");
//                                   } else {
//                                     tempDepartments.add("Orthopedic");
//                                   }
//                                 });
//                               },
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 24),

//                         //////////////////////////////////////////////////////
//                         // 💰 FEE
//                         //////////////////////////////////////////////////////
//                         const Text(
//                           "Consultation Fee",
//                           style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 16,
//                           ),
//                         ),

//                         const SizedBox(height: 12),

//                         Wrap(
//                           spacing: 8,
//                           runSpacing: 8,
//                           children: [
//                             _feeChip(
//                               fee: 100,
//                               selected: tempFee == 100,
//                               onTap: () => setState(() => tempFee = 100),
//                             ),
//                             _feeChip(
//                               fee: 300,
//                               selected: tempFee == 300,
//                               onTap: () => setState(() => tempFee = 300),
//                             ),
//                             _feeChip(
//                               fee: 500,
//                               selected: tempFee == 500,
//                               onTap: () => setState(() => tempFee = 500),
//                             ),
//                             _feeChip(
//                               fee: 1000,
//                               selected: tempFee == 1000,
//                               onTap: () => setState(() => tempFee = 1000),
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 30),

//                         //////////////////////////////////////////////////////
//                         // 🚀 APPLY BUTTON (MOST IMPORTANT)
//                         //////////////////////////////////////////////////////
//                         SizedBox(
//                           width: double.infinity,
//                           child: ElevatedButton(
//                             onPressed: () {
//                               bloc.add(
//                                 ApplyFiltersEvent(
//                                   departments: tempDepartments,
//                                   maxFee: tempFee,
//                                 ),
//                               );

//                               Navigator.pop(context);
//                             },
//                             child: const Text("Apply Filters"),
//                           ),
//                         ),

//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           );
//         },
//       );
//     },
//   );
// }

// ////////////////////////////////////////////////////////////
// /// 🎨 FILTER CHIP
// ////////////////////////////////////////////////////////////

// Widget _filterChip({
//   required String label,
//   required bool selected,
//   required VoidCallback onTap,
// }) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//       decoration: BoxDecoration(
//         color: selected ? const Color(0xFF00C8FF) : Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         label,
//         style: TextStyle(
//           color: selected ? Colors.white : Colors.black87,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     ),
//   );
// }

// ////////////////////////////////////////////////////////////
// /// 💰 FEE CHIP
// ////////////////////////////////////////////////////////////

// Widget _feeChip({
//   required double fee,
//   required bool selected,
//   required VoidCallback onTap,
// }) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//       decoration: BoxDecoration(
//         color: selected ? const Color(0xFF00C8FF) : Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         "Up to ₹${fee.toInt()}",
//         style: TextStyle(
//           color: selected ? Colors.white : Colors.black87,
//         ),
//       ),
//     ),
//   );
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/presentation/screens/doctor_details_screen.dart';
import '../bloc/doctor_bloc.dart';
import '../bloc/doctor_event.dart';
import '../bloc/doctor_state.dart';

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

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            _header(context),

            // 🔍 SEARCH FIELD
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
              child: Container(
                decoration: BoxDecoration(
                  color: _white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: _primaryDark.withOpacity(0.07),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: TextField(
                  autofocus: true,
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: "Search doctors or specialties...",
                    hintStyle: const TextStyle(
                      color: _textLight,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: _primaryDark,
                    ),

                    // 🎯 FILTER ICON
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(8),
                      child: GestureDetector(
                        onTap: () => _openFilterBottomSheet(context),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [_primary, _primaryDark],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.tune_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),

                    filled: true,
                    fillColor: _white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    context.read<DoctorBloc>().add(
                          SearchDoctorsEvent(value),
                        );
                  },
                ),
              ),
            ),

            // 📋 RESULTS
            Expanded(
              child: BlocBuilder<DoctorBloc, DoctorState>(
                builder: (context, state) {
                  // ⏳ loading
                  if (state.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(color: _primary),
                    );
                  }

                  // 🚫 empty
                  if (state.filteredDoctors.isEmpty) {
                    return _emptyState();
                  }

                  // ✅ list
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: state.filteredDoctors.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final doctor = state.filteredDoctors[index];
                      return _doctorCard(context, doctor);
                    },
                  );
                },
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
                'Search Doctors',
                style: TextStyle(
                  color: _textDark,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(width: 42),
        ],
      ),
    );
  }

  // ════════════════════════════════════════
  //  DOCTOR RESULT CARD
  // ════════════════════════════════════════
  Widget _doctorCard(BuildContext context, doctor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DoctorDetailsScreen(
              doctorData: {
                "name": doctor.name,
                "departmentName": doctor.departmentName,
                "experience": doctor.experience,
                "consultationFee": doctor.consultationFee,
                "phone": doctor.phoneNumber.toString(),
                "languages": doctor.languages,
                "qualifications": doctor.qualifications,
                "profileImageUrl":doctor.profileImageUrl,
              },
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: _primaryDark.withOpacity(0.07),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Container(
            //   width: 56,
            //   height: 56,
            //   decoration: BoxDecoration(
            //     shape: BoxShape.circle,
            //     gradient: const LinearGradient(
            //       colors: [_primary, _primaryDark],
            //       begin: Alignment.topLeft,
            //       end: Alignment.bottomRight,
            //     ),
            //     border: Border.all(color: _primaryLight, width: 2),
            //   ),
            //   child: const Icon(Icons.person, color: Colors.white, size: 28),
            // ),

            Container(
  width: 56,
  height: 56,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: _primaryLight,
    border: Border.all(
      color: _primaryLight,
      width: 2,
    ),
  ),
  child: ClipOval(
    child: doctor.profileImageUrl.isNotEmpty
        ? Image.network(
            doctor.profileImageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return const Icon(
                Icons.person,
                color: _primary,
                size: 28,
              );
            },
          )
        : const Icon(
            Icons.person,
            color: _primary,
            size: 28,
          ),
  ),
),


            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _textDark,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _primaryLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      doctor.departmentName,
                      style: const TextStyle(
                        color: _primaryDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.currency_rupee_rounded,
                        size: 13,
                        color: _textMid,
                      ),
                      Text(
                        "${doctor.consultationFee}",
                        style: const TextStyle(
                          color: _textMid,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "consultation fee",
                        style: TextStyle(
                          color: _textLight,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: _bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.chevron_right_rounded,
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
  //  EMPTY STATE
  // ════════════════════════════════════════
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: _primaryLight,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: _primary,
              size: 34,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'No doctors found',
            style: TextStyle(
              color: _textDark,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Try a different name or specialty',
            style: TextStyle(color: _textLight, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🔥 FILTER BOTTOM SHEET
////////////////////////////////////////////////////////////

void _openFilterBottomSheet(BuildContext context) {
  final bloc = context.read<DoctorBloc>();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      // 🧠 LOCAL STATE FOR SELECTION
      Set<String> tempDepartments = {...bloc.state.selectedDepartments};
      double? tempFee = bloc.state.maxFee;

      return StatefulBuilder(
        builder: (context, setState) {
          return SafeArea(
            child: DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.62,
              maxChildSize: 0.9,
              minChildSize: 0.4,
              builder: (context, scrollController) {
                return Container(
                  decoration: const BoxDecoration(
                    color: _white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 🔹 DRAG HANDLE
                          Center(
                            child: Container(
                              width: 44,
                              height: 5,
                              margin: const EdgeInsets.only(bottom: 20),
                              decoration: BoxDecoration(
                                color: _divider,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          // 🔹 TITLE ROW WITH CLEAR
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Filter Doctors",
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: _textDark,
                                ),
                              ),

                              // 🧹 CLEAR BUTTON
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    tempDepartments.clear();
                                    tempFee = null;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _bg,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Text(
                                    "Clear",
                                    style: TextStyle(
                                      color: _textMid,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          //////////////////////////////////////////////////////
                          // 🧠 SPECIALITY
                          //////////////////////////////////////////////////////
                          const Text(
                            "Speciality",
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              color: _textDark,
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Wrap(
                          //   spacing: 10,
                          //   runSpacing: 10,
                          //   children: [
                          //     _filterChip(
                          //       label: "Neurology",
                          //       selected:
                          //           tempDepartments.contains("Neurology"),
                          //       onTap: () {
                          //         setState(() {
                          //           if (tempDepartments
                          //               .contains("Neurology")) {
                          //             tempDepartments.remove("Neurology");
                          //           } else {
                          //             tempDepartments.add("Neurology");
                          //           }
                          //         });
                          //       },
                          //     ),
                          //     _filterChip(
                          //       label: "Cardiology",
                          //       selected:
                          //           tempDepartments.contains("Cardiology"),
                          //       onTap: () {
                          //         setState(() {
                          //           if (tempDepartments
                          //               .contains("Cardiology")) {
                          //             tempDepartments.remove("Cardiology");
                          //           } else {
                          //             tempDepartments.add("Cardiology");
                          //           }
                          //         });
                          //       },
                          //     ),
                          //     _filterChip(
                          //       label: "Orthopedic",
                          //       selected:
                          //           tempDepartments.contains("Orthopedic"),
                          //       onTap: () {
                          //         setState(() {
                          //           if (tempDepartments
                          //               .contains("Orthopedic")) {
                          //             tempDepartments.remove("Orthopedic");
                          //           } else {
                          //             tempDepartments.add("Orthopedic");
                          //           }
                          //         });
                          //       },
                          //     ),
                          //   ],
                          // ),

                          StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection('departments')
      .where('isActive', isEqualTo: true)
      .snapshots(),

  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const CircularProgressIndicator();
    }


    final departments = snapshot.data!.docs;


    return Wrap(
      spacing: 10,
      runSpacing: 10,

      children: departments.map((doc) {

        final data = doc.data() as Map<String,dynamic>;

        final departmentName = data['name'];


        return _filterChip(
          label: departmentName,

          selected: tempDepartments.contains(departmentName),

          onTap: () {

            setState(() {

              if(tempDepartments.contains(departmentName)){

                tempDepartments.remove(departmentName);

              }else{

                tempDepartments.add(departmentName);

              }

            });

          },
        );

      }).toList(),

    );

  },
),

                          const SizedBox(height: 28),

                          //////////////////////////////////////////////////////
                          // 💰 FEE
                          //////////////////////////////////////////////////////
                          const Text(
                            "Consultation Fee",
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                              color: _textDark,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              _feeChip(
                                fee: 100,
                                selected: tempFee == 100,
                                onTap: () => setState(() => tempFee = 100),
                              ),
                              _feeChip(
                                fee: 300,
                                selected: tempFee == 300,
                                onTap: () => setState(() => tempFee = 300),
                              ),
                              _feeChip(
                                fee: 500,
                                selected: tempFee == 500,
                                onTap: () => setState(() => tempFee = 500),
                              ),
                              _feeChip(
                                fee: 1000,
                                selected: tempFee == 1000,
                                onTap: () => setState(() => tempFee = 1000),
                              ),
                            ],
                          ),

                          const SizedBox(height: 32),

                          //////////////////////////////////////////////////////
                          // 🚀 APPLY BUTTON (MOST IMPORTANT)
                          //////////////////////////////////////////////////////
                          GestureDetector(
                            onTap: () {
                              bloc.add(
                                ApplyFiltersEvent(
                                  departments: tempDepartments,
                                  maxFee: tempFee,
                                ),
                              );

                              Navigator.pop(context);
                            },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                              ),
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
                              child: const Center(
                                child: Text(
                                  "Apply Filters",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      );
    },
  );
}

////////////////////////////////////////////////////////////
/// 🎨 FILTER CHIP
////////////////////////////////////////////////////////////

Widget _filterChip({
  required String label,
  required bool selected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        gradient: selected
            ? const LinearGradient(colors: [_primary, _primaryDark])
            : null,
        color: selected ? null : _bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? Colors.transparent : _divider,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.white : _textMid,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
    ),
  );
}

////////////////////////////////////////////////////////////
/// 💰 FEE CHIP
////////////////////////////////////////////////////////////

Widget _feeChip({
  required double fee,
  required bool selected,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        gradient: selected
            ? const LinearGradient(colors: [_primary, _primaryDark])
            : null,
        color: selected ? null : _bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? Colors.transparent : _divider,
        ),
      ),
      child: Text(
        "Up to ₹${fee.toInt()}",
        style: TextStyle(
          color: selected ? Colors.white : _textMid,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
    ),
  );
}