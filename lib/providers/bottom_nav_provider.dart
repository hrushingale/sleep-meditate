

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';

class BottomNavProvider extends ChangeNotifier{


  int _page=1;

  int get page=>_page;


  void setPage(int value){
    _page=value;
    // _navigationKey.currentState!.setPage(_page);
    notifyListeners();
  }

}