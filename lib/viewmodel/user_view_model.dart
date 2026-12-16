import 'package:android1/model/user_model.dart';
import 'package:android1/repository/user_repo.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({required UserRepo repo}) : _userRepo = repo;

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

  UserModel? _users;

  UserModel? get users => _users;

  List<UserModel>? _allUser;

  List<UserModel>? get allUser => _allUser;

  Future<void> getUserById(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final data = await _userRepo.getUserById(id);
      _users = data;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      _users = null;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllUser() async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final data = await _userRepo.getAllUser();
      _allUser = data;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      _allUser = null;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final uid = await _userRepo.login(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final uid = await _userRepo.register(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> forgetPassword(String email) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.forgetPassword(email);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> logout() async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.logout();
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> addUser(String id, UserModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.addUser(id, model);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteUser(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.deleteUser(id);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProfile(String id, UserModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await _userRepo.editProfile(id, model);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
}
