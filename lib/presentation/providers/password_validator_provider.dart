import 'package:flutter/cupertino.dart';

class PasswordValidatorProvider extends ChangeNotifier{
  String _password = '';
  bool _isFieldFocused = false;

  void updatePassword(String value) {
    _password = value;
    notifyListeners();
  }
  void setFocus(bool isFocused) {
    _isFieldFocused = isFocused;
    notifyListeners();
  }

  bool get isFieldFocused => _isFieldFocused;
  bool get hasUppercase => _password.contains(RegExp(r'[A-Z]'));
  bool get hasLowercase => _password.contains(RegExp(r'[a-z]'));
  bool get hasNumber => _password.contains(RegExp(r'[0-9]'));
  bool get hasSpecialChar => _password.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));
  bool get hasMinLength => _password.length >= 8;

  bool get isValid =>
      hasUppercase && hasLowercase && hasNumber && hasSpecialChar && hasMinLength;
}





