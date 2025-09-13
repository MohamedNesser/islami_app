import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:islamyapp/them_data.dart';
import 'package:provider/provider.dart';

class appprovider extends ChangeNotifier {
  String applanguage = 'en';
  ThemeMode changethemedate = ThemeMode.light;

  void changelanguage(String newlanguage) {
    if (applanguage == newlanguage) {
      return;
    }
    applanguage = newlanguage;
    notifyListeners();
  }

  void changethememode(ThemeMode newtheme) {
    if (changethemedate == newtheme) {
      return;
    }
    changethemedate = newtheme;
    notifyListeners();
  }
}
