import 'package:flutter/material.dart';
import 'package:islamyapp/app_color.dart';
import 'package:islamyapp/provider/provider_language.dart';
import 'package:islamyapp/screens/hadeth/hadeth_tap.dart';
import 'package:islamyapp/screens/quran/quran_tap.dart';
import 'package:islamyapp/screens/radio/radio_tap.dart';
import 'package:islamyapp/screens/sebha/sebha_tap.dart';
import 'package:islamyapp/screens/settings/setting_screen.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "Homa_page";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<appprovider>(context);
    return Stack(
      children: [

        provider.changethemedate == ThemeMode.dark ?
        Image.asset("assets/images/dark_background.png",
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ) :
        Image.asset("assets/images/background.png",
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.app_title,
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyLarge,
            ),
          ),
          body: taps[selectedindex],

          bottomNavigationBar: Theme(

            data: Theme.of(context).copyWith(
                canvasColor: AppColor.primarycolor
            ),
            child: BottomNavigationBar(
                currentIndex: selectedindex,
                onTap: (index) {
                  selectedindex = index;
                  setState(() {

                  });
                },
                items: [
                  BottomNavigationBarItem(
                      icon: ImageIcon(
                          AssetImage("assets/images/icon_quran.png")
                      ), label: AppLocalizations.of(context)!.quran_name
                  )
                  , BottomNavigationBarItem(
                      icon: ImageIcon(
                          AssetImage("assets/images/icon_hades.png")),
                      label: AppLocalizations.of(context)!.hadeth_name
                  ), BottomNavigationBarItem(
                      icon: ImageIcon(
                          AssetImage("assets/images/icon_sebha.png")
                      ), label: AppLocalizations.of(context)!.sebha_name
                  )
                  , BottomNavigationBarItem(
                      icon: ImageIcon(
                          AssetImage("assets/images/icon_radio.png")),
                      label: AppLocalizations.of(context)!.radio_name
                  ),
                  BottomNavigationBarItem(
                      icon: Icon(Icons.settings),
                      label: AppLocalizations.of(context)!.setting_name
                  )

                ]
            ),
          ),

        )
      ],
    );
  }

  List<Widget>taps = [
    quran_tap(), hadethtap(), SebhaTap(), radiotap(), SettingScreen()
  ];
}
