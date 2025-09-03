import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalizationProvider extends ChangeNotifier {
  late bool isArabic;
  SharedPreferences preferences;
  LocalizationProvider({required this.preferences}) {
    isArabic = preferences.getBool("isArabic") ?? false;
  }

  void changeLanguage() {
    isArabic = !isArabic;
    preferences.setBool("isArabic", isArabic);
    notifyListeners();
  }
}
