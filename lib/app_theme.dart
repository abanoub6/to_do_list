import 'package:flutter/material.dart';

class AppTheme {
  static Color primary = Color(0xff5D9CEC);
  static Color green = Color(0xff61E757);
  static Color red = Color(0xffEC4B4B);
  static Color backGroundLight = Color(0xffDFECDB);
  static Color backGroundDark = Color(0xff060E1E);
  static Color white = Color(0xffFFFFFF);
  static Color grey = Color(0xffC8C9CB);

  static ThemeData lightTheme = ThemeData(
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: white,
      shape: CircleBorder(side: BorderSide(color: Colors.white, width: 4)),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: primary,
      unselectedItemColor: grey,
      showSelectedLabels: false,
      showUnselectedLabels: false,
    ),
    primaryColor: primary,
    scaffoldBackgroundColor: backGroundLight,
  );
  static ThemeData darkTheme = ThemeData(
    primaryColor: primary,
    scaffoldBackgroundColor: backGroundDark,
  );
}
