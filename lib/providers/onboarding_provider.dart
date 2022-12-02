

import 'package:flutter/cupertino.dart';

class OnboardingProvider extends ChangeNotifier{

  int _page=0;

  int get getPage=>_page;

  void setPage(int value){
    _page=value;
    notifyListeners();
  }




}