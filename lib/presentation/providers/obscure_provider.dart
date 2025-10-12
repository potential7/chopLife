import 'package:flutter/cupertino.dart';

class ObscureProvider extends ChangeNotifier{
   bool _obscure = false;

  bool get obscure => _obscure;

  void toggleObscure() {
    _obscure = !_obscure;
    notifyListeners();
  }


}
