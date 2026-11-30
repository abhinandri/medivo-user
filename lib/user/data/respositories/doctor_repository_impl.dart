

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:user_app/user/data/models/doctor_model.dart';
import 'package:user_app/user/domain/entities/doctor_entity.dart';
import 'package:user_app/user/domain/repositories/doctor_repository.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  final FirebaseFirestore firestore;

  DoctorRepositoryImpl(this.firestore);

  Future<List<DoctorEntity>> getApprovedDoctors() async {
    final snapshot = await firestore
        .collection('doctors')
        .where('status', isEqualTo: 'approved')
        .get();

    return snapshot.docs
        .map((e) => DoctorModel.fromMap({
              ...e.data(),
              "id": e.id,
            }))
        .toList();
  }
}