import 'package:flutter/material.dart';
import 'package:islamyapp/app_color.dart';

class MyThemData {
  static final ThemeData Lightmode = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      elevation: 0,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        color: AppColor.textcolor,
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: Color(0xff242424),
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      bodySmall: TextStyle(
        color: Color(0xf4ffffff),
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColor.selectcolor,
      showUnselectedLabels: true,
      selectedLabelStyle: TextStyle(fontSize: 20),
      selectedIconTheme: IconThemeData(size: 40),
    ),
  );

  static final ThemeData darkmode = ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true,
      elevation: 0,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        color: AppColor.textdarkcolor,
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: AppColor.selectdarkcolor,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      bodySmall: TextStyle(
        color: AppColor.ayacolor,
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColor.primarydarkcolor,
      showUnselectedLabels: true,
      selectedLabelStyle: TextStyle(fontSize: 20),
      selectedIconTheme: IconThemeData(size: 40),
    ),
  );
}
