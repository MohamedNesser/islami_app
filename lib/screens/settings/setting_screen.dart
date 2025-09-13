import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamyapp/app_color.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../provider/provider_language.dart';
import 'bottom_sheet_language.dart';
import 'bottom_sheet_them.dart' show BottomSheetthem;

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppLocalizations.of(context)!.language_name),
          SizedBox(height: 10),
          InkWell(
            onTap: () {
              Showbottomsheet();
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.primarycolor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("english"),
                  Icon(Icons.arrow_drop_down, size: 50),
                ],
              ),
            ),
          ),
          Text(AppLocalizations.of(context)!.mode),
          SizedBox(height: 10),
          InkWell(
            onTap: () {
              Showbottomsheetthem();
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.primarycolor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Dark Mode"),
                  Icon(Icons.arrow_drop_down, size: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void Showbottomsheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => BottomSheetLanguage(),
    );
  }

  void Showbottomsheetthem() {
    showModalBottomSheet(
      context: context,
      builder: (context) => BottomSheetthem(),
    );
  }
}
