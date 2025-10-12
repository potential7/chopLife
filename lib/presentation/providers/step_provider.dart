import 'package:flutter/foundation.dart';

class StepProvider with ChangeNotifier{
  int _currentStep = 1;
  final int _maxStep = 3;

  int get currentStep => _currentStep;
  int get maxStep => _maxStep;

  void nextStep() {
    if(_currentStep<_maxStep) {
      _currentStep ++;
    }
    notifyListeners();
  }

  void previousStep(){
    if(_currentStep > 1) {
      _currentStep--;
    }
    notifyListeners();
  }

  void resetStep(){
    _currentStep = 1;
    notifyListeners();
  }

}
