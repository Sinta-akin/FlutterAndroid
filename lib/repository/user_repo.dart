import 'package:firebase_auth/firebase_auth.dart';
import 'package:android1/model/user_model.dart';

abstract class UserRepo {
  Future<void> registerUser(UserModel userModel, String password);
  Future<UserCredential> loginUser(String email, String password);
  Future<void> logoutUser();
}
