import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  late bool isDarkMode;
  SharedPreferences preferences;
  ThemeProvider({required this.preferences}) {
    isDarkMode = preferences.getBool("isDarkMode") ?? false;
  }
  void changeTheme() {
    isDarkMode = !isDarkMode;
    preferences.setBool("isDarkMode", isDarkMode);
    notifyListeners();
  }
}
