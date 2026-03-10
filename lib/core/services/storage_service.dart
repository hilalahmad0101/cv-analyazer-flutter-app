import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String?> uploadCV(String uid, File file) async {
    try {
      String fileName = path.basename(file.path);
      Reference ref = _storage.ref().child('users/$uid/cvs/$fileName');

      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot snapshot = await uploadTask;

      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading CV: $e');
      return null;
    }
  }

  Future<String?> uploadProfileImage(String uid, File file) async {
    try {
      Reference ref = _storage.ref().child('users/$uid/profile_image.jpg');
      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      print('Error uploading profile image: $e');
      return null;
    }
  }
}
