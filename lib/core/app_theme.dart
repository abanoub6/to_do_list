import 'package:flutter/material.dart';

class AppTheme {
  static Color primary = const Color(0xff5D9CEC);
  static Color green = const Color(0xff61E757);
  static Color red = const Color(0xffEC4B4B);
  static Color backGroundLight = const Color(0xffDFECDB);
  static Color backGroundDark = const Color(0xff060E1E);
  static Color white = const Color(0xffFFFFFF);
  static Color grey = const Color(0xffC8C9CB);
  static Color black = const Color(0xff000000);

  // ---------- Light Theme ----------
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: primary,
    scaffoldBackgroundColor: backGroundLight,

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: primary,
      elevation: 0,
    ),

    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontSize: 18,
        color: primary,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        color: black,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: black, // النصوص اللي بيتكتب في TextField
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: grey), // hint text
      border: OutlineInputBorder(),
      enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: grey)),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primary, width: 2),
      ),
    ),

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
      backgroundColor: white,
    ),
  );

  // ---------- Dark Theme ----------
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primary,
    scaffoldBackgroundColor: backGroundDark,

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: white,
      elevation: 0,
    ),

    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontSize: 18,
        color: primary,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        color: white,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        fontSize: 16,
        color: white, // النصوص اللي بيتكتب في TextField
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: Colors.white70), // hint text أبيض فاتح
      border: OutlineInputBorder(),
      enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: grey)),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: primary, width: 2),
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: white,
      shape: CircleBorder(side: BorderSide(color: Colors.black, width: 4)),
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: primary,
      unselectedItemColor: grey,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      backgroundColor: backGroundDark,
    ),
  );
}
