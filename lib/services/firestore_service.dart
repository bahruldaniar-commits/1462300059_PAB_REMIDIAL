// lib/services/firestore_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _uid => _auth.currentUser!.uid;

  // ==================== FAVORITES ====================

  // Tambah artikel ke favorites
  Future<void> addFavorite(int articleId, String title) async {
    await _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(articleId.toString())
        .set({
      'articleId': articleId,
      'title': title,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  // Hapus dari favorites
  Future<void> removeFavorite(int articleId) async {
    await _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(articleId.toString())
        .delete();
  }

  // Cek apakah artikel sudah difavorite
  Future<bool> isFavorite(int articleId) async {
    final doc = await _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .doc(articleId.toString())
        .get();
    return doc.exists;
  }

  // Stream real-time favorites
  Stream<QuerySnapshot> favoritesStream() {
    return _db
        .collection('users')
        .doc(_uid)
        .collection('favorites')
        .orderBy('savedAt', descending: true)
        .snapshots();
  }

  // ==================== USER PROFILE ====================

  // Ambil data profil user
  Stream<DocumentSnapshot> userProfileStream() {
    return _db.collection('users').doc(_uid).snapshots();
  }

  // Update profil user
  Future<void> updateProfile({
    required String name,
    required String instagram,
  }) async {
    await _db.collection('users').doc(_uid).update({
      'name': name,
      'instagram': instagram,
    });
  }
}
