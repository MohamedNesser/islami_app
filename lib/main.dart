import 'package:flutter/material.dart';
import 'package:islamyapp/provider/provider_language.dart';
import 'package:islamyapp/screens/hadeth/hadeth_details.dart';
import 'package:islamyapp/screens/hadeth/hadeth_tap.dart';
import 'package:islamyapp/screens/home_screen.dart';
import 'package:islamyapp/screens/quran/soura_details.dart';
import 'package:islamyapp/screens/sebha/sebha_tap.dart';
import 'package:islamyapp/them_data.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => appprovider(),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<appprovider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(provider.applanguage),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        SouraDetails.routeName: (context) => SouraDetails(),
        SebhaTap.routeName: (context) => SebhaTap(),
        hadethtap.routeName: (context) => hadethtap()
        , HadethDetals.routeName: (context) => HadethDetals()
      },
      theme: MyThemData.Lightmode,
      themeMode: provider.changethemedate,
      darkTheme: MyThemData.darkmode,
    );
  }
}
