import 'package:flutter/cupertino.dart';

class HomeProvider extends ChangeNotifier{
  int _currentIndex = 0;

  int get currentIndex
   =>  _currentIndex;


  void setPage(int index){
    _currentIndex = index;
    notifyListeners();
  }

}