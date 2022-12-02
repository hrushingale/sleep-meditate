


import 'package:flutter/cupertino.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsProvider extends ChangeNotifier{

  bool _toggle=false;

  bool get toggle=>_toggle;

  void setToggle(){
    _toggle=!_toggle;
    notifyListeners();
  }

  void shareApp(){
    Share.share('App Link: http://play.google.com/store/apps/details?id=com.example.sleep' );
  }

  Future<void> launchInBrowser(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
  Future<void> launchEmail() async {
    final Uri params=Uri(
        scheme: 'mailto',
        path: 'support@tokntech.com',
        queryParameters: {
          'subject':'Query',
          'body':'Hi!'
        }
    );
    if(await canLaunchUrl(params)){
      await launchUrl(params);
    }
    else{
      print('Email launch failed');
    }

  }

}

