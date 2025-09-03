import 'package:abanoub/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider with ChangeNotifier {
  late bool isLoged;
  TextEditingController LogEmail = TextEditingController();
  TextEditingController LogPassword = TextEditingController();
  TextEditingController registerName = TextEditingController();
  TextEditingController registerEmail = TextEditingController();
  TextEditingController registerPassword = TextEditingController();
  SharedPreferences preferences;
  UserProvider({required this.preferences}) {
    isLoged = preferences.getBool("isLoged") ?? false;
  }
  void saveLogin() {
    isLoged = true;
    preferences.setBool("isLoged", isLoged);
    notifyListeners();
  }

  void deleteLogin() {
    isLoged = false;
    preferences.setBool("isLoged", isLoged);
    preferences.remove("userId");
    notifyListeners();
  }

  UserModel? currentUser;
  void updateUser(UserModel? user) {
    currentUser = user;
    if (user != null) {
      preferences.setString("userId", user.id);
      saveLogin(); // علشان يربط بين الـ userId و isLoged
    } else {
      preferences.remove("userId");
      deleteLogin();
    }
    notifyListeners();
  }
}
