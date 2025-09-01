import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:full_app/models/user_model.dart';

class FiretoreService {
  final _firestore = FirebaseFirestore.instance;

  Future<void> saveUser(UserModel user) async {
    try {
      await _firestore.collection("users").doc(user.uid).set(user.toJson());
    } on FirebaseAuthException catch (e) {
      throw Exception(switch (e.code) {
        "already_exists" => "user already exists",
        'permission denied' => "you do not have permission",
        _ => 'Something went wrong: ${e.message}',
      });
    }
  }

  Future<UserModel?> fetchUser(String uid) async {
    final data = await _firestore.collection("users").doc(uid).get();
    final doc = UserModel.fromJson(data.data()!);
    return doc;
  }

  Future<void> deleteUser() async {
    await _firestore.collection("users").doc().delete();
  }

  Future<void> updateUser(UserModel user) async {
    await _firestore.collection("users").doc().update(user.toJson());
  }
}
