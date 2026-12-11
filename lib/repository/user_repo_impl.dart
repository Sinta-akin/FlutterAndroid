import 'package:android1/model/user_model.dart';
import 'package:android1/repository/user_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepoImpl implements UserRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<UserCredential> loginUser(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logoutUser() async {
    await _auth.signOut();
  }

  @override
  Future<void> registerUser(UserModel userModel, String password) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: userModel.email,
        password: password,
      );
      String uid = credential.user!.uid;
      userModel.id = uid;
      await _firestore.collection('users').doc(uid).set(userModel.toMap());
    } catch (e) {
      rethrow;
    }
  }
}
