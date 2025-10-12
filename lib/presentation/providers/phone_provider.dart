import 'package:flutter/material.dart';

class PhoneProvider extends ChangeNotifier {
  String _countryCode = "+234"; // default (Nigeria)
  String _phoneNumber = "";

  String get countryCode => _countryCode;
  String get phoneNumber => _phoneNumber;

  void setCountryCode(String code) {
    _countryCode = code;
    notifyListeners();
  }

  void setPhoneNumber(String number) {
    _phoneNumber = number;
    notifyListeners();
  }
}
