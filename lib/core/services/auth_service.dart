import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // REGISTER
  Future<UserCredential> registerUser({
    required String email,
    required String password,
    required String name,
  }) async {
    UserCredential userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Create Firestore user document
    await _db.collection('users').doc(userCred.user!.uid).set({
      'uid': userCred.user!.uid,
      'name': name,
      'email': email,
      'dietaryTags': [],
      'isVerified': false,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return userCred;
  }

  // LOGIN
  Future<UserCredential> loginUser({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }

  // CURRENT USER
  User? get currentUser => _auth.currentUser;
}
