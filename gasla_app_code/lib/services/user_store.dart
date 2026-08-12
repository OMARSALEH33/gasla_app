import 'package:flutter/material.dart';

class UserStore extends ChangeNotifier {
  static final UserStore instance = UserStore._internal();
  UserStore._internal();

  String name = 'عمر بسام';
  String phone = '+962790000000';
  String email = 'omar@example.com';

  void updateUserProfile({required String newName, required String newPhone}) {
    name = newName;
    phone = newPhone;
    notifyListeners();
  }

  void setUserData({required String name, required String phone, String? email}) {
    this.name = name;
    this.phone = phone;
    if (email != null) this.email = email;
    notifyListeners();
  }
}