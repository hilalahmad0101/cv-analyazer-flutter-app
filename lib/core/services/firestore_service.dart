import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- Profile Management ---

  Future<void> createUserProfile(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).set(data, SetOptions(merge: true));
  }

  Stream<DocumentSnapshot> getUserProfile(String uid) {
    return _db.collection('users').doc(uid).snapshots();
  }

  // --- CV History ---

  Future<void> addAnalysisResult(
    String uid,
    Map<String, dynamic> result,
  ) async {
    await _db.collection('users').doc(uid).collection('history').add({
      ...result,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getCVHistory(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('history')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // --- CV Documents ---

  Future<void> addDocument(String uid, Map<String, dynamic> docInfo) async {
    await _db.collection('users').doc(uid).collection('documents').add({
      ...docInfo,
      'uploadedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateProfileImage(String uid, String imageUrl) async {
    await _db.collection('users').doc(uid).update({
      'profileImageUrl': imageUrl,
    });
  }
}
