import 'package:android1/model/user_model.dart';
import 'package:android1/repository/user_repo.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({required UserRepo userRepo}) : _userRepo = userRepo;

  bool _visibility = false;
  bool get visibility => _visibility;

  void updateVisibility(bool value) {
    _visibility = value;
    notifyListeners();
  }

  bool _loading = false;
  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _userId;
  String? get userId => _userId;

  void setUserId(String value) {
    _userId = value;
    notifyListeners();
  }

  String? _error;
  String? get error => _error;

  void setErrorMessage(String? value) {
    _error = value;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final credential = await _userRepo.loginUser(email, password);
      _userId = credential.user?.uid;
      setLoading(false);
      return true;
    } catch (e) {
      setErrorMessage(e.toString());
      setLoading(false);
      return false;
    }
  }

  Future<bool> register(UserModel userModel, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.registerUser(userModel, password);
      setLoading(false);
      return true;
    } catch (e) {
      setErrorMessage(e.toString());
      setLoading(false);
      return false;
    }
  }
}
