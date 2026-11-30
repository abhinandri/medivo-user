import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:user_app/user/core/services/notification_service.dart';

class UserAuthRemoteDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<void> login(String email, String password) async {
    await _auth.signInWithEmailAndPassword(email: email, password: password);

    await NotificationService.initialize();
  }

  Future<String> getFirebaseIdToken() async {
  final user = _auth.currentUser;

  if (user == null) {
    throw Exception('User is not authenticated');
  }

  final idToken = await user.getIdToken();

  if (idToken == null || idToken.isEmpty) {
    throw Exception('Unable to retrieve Firebase ID token');
  }

  return idToken;
}

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final uid = credential.user!.uid;

    await _firestore.collection('users').doc(uid).set({
      'id': uid,
      'name': name,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    });

    await NotificationService.initialize();
  }

  // ---------------- GOOGLE SIGN IN ----------------
  Future<void> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();

    if (googleUser == null) {
      throw Exception('Google sign-in cancelled');
    }

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
      accessToken: googleAuth.accessToken,
    );

    final userCred = await _auth.signInWithCredential(credential);

    final user = userCred.user!;
    final uid = user.uid;

    final doc = await _firestore.collection('users').doc(uid).get();

    // 👉 Save only if new user
    if (!doc.exists) {
      await _firestore.collection('users').doc(uid).set({
        'id': uid,
        'name': user.displayName ?? '',
        'email': user.email ?? '',
        'photoUrl': user.photoURL,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    await NotificationService.initialize();
  }
}
