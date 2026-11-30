// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:user_app/user/presentation/bloc/department_bloc.dart';
// import 'package:user_app/user/presentation/bloc/department_state.dart'
//     show DepartmentState, DepartmentStatus;
// import 'package:user_app/user/presentation/screens/doctors_list_screen.dart';

// class DepartmentsScreen extends StatelessWidget {
//   const DepartmentsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Departments')),

//       body: BlocBuilder<DepartmentBloc, DepartmentState>(
//         builder: (context, state) {
//           if (state.status == DepartmentStatus.loading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (state.status == DepartmentStatus.failure) {
//             return Center(child: Text(state.error ?? 'Error'));
//           }

//           if (state.status == DepartmentStatus.success) {
//             if (state.departments.isEmpty) {
//               return Center(
//                 child:  Text('No departments available'),
//               );
//             }
//             return ListView.builder(
//               itemCount: state.departments.length,
//               itemBuilder: (context, index) {
//                 final dep = state.departments[index];

//                 return Padding(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 8,
//                   ),
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(16),
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               DoctorsListScreen(departmentName: dep.name),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             blurRadius: 8,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         children: [
//                           const CircleAvatar(
//                             radius: 22,
//                             backgroundColor: Color(0xFF667EEA),
//                             child: Icon(
//                               Icons.local_hospital,
//                               color: Colors.white,
//                             ),
//                           ),
//                           const SizedBox(width: 14),
//                           Expanded(
//                             child: Text(
//                               dep.name,
//                               style: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                           const Icon(Icons.arrow_forward_ios, size: 16),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//           }

//           return const SizedBox();
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/presentation/bloc/department_bloc.dart';
import 'package:user_app/user/presentation/bloc/department_state.dart'
    show DepartmentState, DepartmentStatus;
import 'package:user_app/user/presentation/screens/doctors_list_screen.dart';

class DepartmentsScreen extends StatelessWidget {
  const DepartmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Departments'),
        backgroundColor: const Color(0xFF00C8FF),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: BlocBuilder<DepartmentBloc, DepartmentState>(
        builder: (context, state) {
          if (state.status == DepartmentStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == DepartmentStatus.failure) {
            return Center(child: Text(state.error ?? 'Error'));
          }

          if (state.status == DepartmentStatus.success) {
            if (state.departments.isEmpty) {
              return const Center(
                child: Text('No departments available'),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.only(top: 12, bottom: 20),
              itemCount: state.departments.length,
              itemBuilder: (context, index) {
                final dep = state.departments[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DoctorsListScreen(departmentName: dep.name),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF00C8FF).withOpacity(0.15),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // 🔥 ICON BOX
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF00C8FF),
                                  Color(0xFF0099CC),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              _getEmoji(dep.name),
                              style: TextStyle(fontSize: 22),
                              
 
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Text(
                              dep.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}

String _getEmoji(String name) {
  final n = name.toLowerCase();

  if (n.contains('cardio')) return '❤️';
  if (n.contains('neuro')) return '🧠';
  if (n.contains('gyna') || n.contains('obst')) return '🤰';
  if (n.contains('psych')) return '🧠';
  if (n.contains('ortho')) return '🦴';
  if (n.contains('derma') || n.contains('skin')) return '🧴';
  if (n.contains('ent')) return '👂';
  if (n.contains('pedi')) return '👶';
  if (n.contains('eye') || n.contains('ophtha')) return '👁️';

  return '🏥'; // default
}
