// lib/services/auth_service.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Ambil user yang sedang login
  User? get currentUser => _auth.currentUser;

  // ----- REGISTER -----
  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Simpan profil ke Firestore
    await _firestore.collection('users').doc(credential.user!.uid).set({
      'uid': credential.user!.uid,
      'name': name,
      'email': email,
      'instagram': '',
      'photoUrl': '',
      'createdAt': FieldValue.serverTimestamp(),
    });

    // Simpan session ke SharedPreferences
    await _saveSession(credential.user!.uid, email, name);

    return credential;
  }

  // ----- LOGIN -----
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Ambil nama dari Firestore
    final doc = await _firestore
        .collection('users')
        .doc(credential.user!.uid)
        .get();
    final name = doc.data()?['name'] ?? '';

    // Simpan session ke SharedPreferences
    await _saveSession(credential.user!.uid, email, name);

    return credential;
  }

  // ----- FORGOT PASSWORD -----
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  // ----- LOGOUT -----
  Future<void> logout() async {
    await _auth.signOut();
    await _clearSession();
  }

  // ----- SESSION HELPERS -----
  Future<void> _saveSession(String uid, String email, String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('uid', uid);
    await prefs.setString('email', email);
    await prefs.setString('name', name);
    await prefs.setBool('isLoggedIn', true);
  }

  Future<void> _clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  Future<String?> getStoredUid() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('uid');
  }
}
