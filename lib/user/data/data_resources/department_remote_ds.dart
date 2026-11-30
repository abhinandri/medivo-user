import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/department.dart';

class DepartmentRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Department>> getDepartments() async {
    final snapshot = await _firestore
        .collection('departments')
        .where('isActive', isEqualTo: true)
        .get();

    return snapshot.docs.map((doc) {
      return Department(
        id: doc.id,
        name: doc['name'],
      );
    }).toList();
  }
}
