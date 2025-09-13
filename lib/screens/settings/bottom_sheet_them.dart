import 'package:provider/provider.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamyapp/app_color.dart';

import '../../provider/provider_language.dart';

class BottomSheetthem extends StatefulWidget {
  const BottomSheetthem({super.key});

  @override
  State<BottomSheetthem> createState() => _BottomSheetLanguageState();
}

class _BottomSheetLanguageState extends State<BottomSheetthem> {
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
                  provider.changethememode(ThemeMode.light);
                },
                child: Text("Light Mode"),
              ),
              Icon(Icons.check),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              InkWell(
                onTap: () {
                  provider.changethememode(ThemeMode.dark);
                },
                child: Text("Dark Mode"),
              ),
              Icon(Icons.check),
            ],
          ),
        ],
      ),
    );
  }
}
