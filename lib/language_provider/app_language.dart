import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';

class AppLanguage extends ChangeNotifier {
  Locale? _appLocale ;
  Locale? get appLocal => _appLocale ;

  void changeLanguage(Locale type) async {
    if (_appLocale == type) {
      return;
    }
    if (type ==const Locale("ro")) {
      _appLocale =const Locale("ro");
      UserSessionManager.saveLanguageCode("ro");
    } else if (type ==const Locale("en")) {
      _appLocale = const Locale("en");
      UserSessionManager.saveLanguageCode("en");
    } else if (type ==const Locale("es")) {
      _appLocale = const Locale("es");
      UserSessionManager.saveLanguageCode("es");
    }
    notifyListeners();
  }
}

String etLanguageId(){
  switch(UserSessionManager.getLanguageCode()){
    case "en":
      return "1";
    case "ro":
      return "2";
    case "es":
      return "3";
    default:
      return "1";
  }
}