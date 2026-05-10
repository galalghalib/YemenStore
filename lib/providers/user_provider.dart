import 'package:flutter/material.dart';
import '../data/models/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel _user = UserModel(
    name: 'جلال غالب',
    email: 'galal@gmail.com',
  );

  UserModel get user => _user;

  void updateUser(String name, String email) {
    _user = _user.copyWith(name: name, email: email);
    notifyListeners();
  }

  void updateName(String name) {
    _user = _user.copyWith(name: name);
    notifyListeners();
  }

  void updateEmail(String email) {
    _user = _user.copyWith(email: email);
    notifyListeners();
  }
}