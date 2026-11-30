import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/services/cloudinary_service.dart';

class UserProfileRemoteDataSource {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  UserProfileRemoteDataSource({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance;

  Future<Map<String, dynamic>> getUserProfile() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    final doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) {
      throw Exception('User profile not found');
    }

    return doc.data()!;
  }

  Future<void> updateUserName(String name) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({
      'name': name.trim(),
    });
  }

  Future<String> updateProfileImage(String imagePath) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    final file = File(imagePath);

    final imageUrl = await CloudinaryService.uploadProfileImage(file);

    debugPrint('☁️ Cloudinary URL: $imageUrl');

    if (imageUrl == null) {
      throw Exception('Failed to upload profile image');
    }

    debugPrint('🔥 Updating Firestore...');

    await _firestore
        .collection('users')
        .doc(user.uid)
        .update({
      'photoUrl': imageUrl,
    });

    debugPrint('✅ Firestore photoUrl updated');

    return imageUrl;
  }
}