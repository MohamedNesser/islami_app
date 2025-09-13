import 'package:provider/provider.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamyapp/app_color.dart';

import '../../provider/provider_language.dart';

class BottomSheetLanguage extends StatefulWidget {
  const BottomSheetLanguage({super.key});

  @override
  State<BottomSheetLanguage> createState() => _BottomSheetLanguageState();
}

class _BottomSheetLanguageState extends State<BottomSheetLanguage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<appprovider>(context);

    return Scaffold(
      backgroundColor: AppColor.primarycolor,
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: () {
                  provider.changelanguage('en');
                },
                child: Text("english"),
              ),
              Icon(Icons.check),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: () {
                  provider.changelanguage('ar');
                },
                child: Text("Arabic"),
              ),
              Icon(Icons.check),
            ],
          ),
        ],
      ),
    );
  }
}
