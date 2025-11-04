import 'package:flutter/material.dart';

class LoginStatus extends ChangeNotifier {
  bool _isLogin = false;

  bool get isLogin => _isLogin;

  void updateLogin(bool isLogin) {
    _isLogin = isLogin;
    notifyListeners();
  }
}
