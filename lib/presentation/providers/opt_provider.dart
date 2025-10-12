
import 'package:flutter/cupertino.dart';

class OtpProvider extends ChangeNotifier {
  final int length = 6;
  List<String> code = List.filled(6, '');
  final List<TextEditingController> controllers = [];
  final List<FocusNode> focusNodes = [];

  OtpProvider() {
    for (int i = 0; i < length; i++) {
      controllers.add(TextEditingController());
      focusNodes.add(FocusNode());
    }
  }

  void onChanged(String value, int index) {
    if (value.isNotEmpty) {
      code[index] = value;
      if (index < length - 1) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    } else {
      code[index] = '';
    }
    notifyListeners();
  }

  void onPaste(String value) {
    final chars = value.trim().split('');
    for (int i = 0; i < length && i < chars.length; i++) {
      code[i] = chars[i];
      controllers[i].text = chars[i];
    }
    notifyListeners();
  }

  bool get isComplete => !code.contains('');

  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }
}
