import 'package:flutter/material.dart';
import 'package:user_app/user/presentation/screens/doctor_details_screen.dart';

class FeaturedDoctorCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const FeaturedDoctorCard( {super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DoctorDetailsScreen(doctorData: data),
          ),
        );
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 15),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            const CircleAvatar(radius: 28, child: Icon(Icons.person)),
            const SizedBox(height: 8),
            Text(
              data['name'] ?? 'Doctor',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              data['departmentName'] ?? '',
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 4),
            const Text('⭐ 4.8', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
