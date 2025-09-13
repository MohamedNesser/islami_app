import 'package:flutter/material.dart';
import 'package:islamyapp/provider/provider_language.dart';
import 'package:islamyapp/screens/hadeth/hadeth_tap.dart';
import 'package:provider/provider.dart';

import '../../app_color.dart';
import '../../them_data.dart';
import '../../widgets/item_hadeth_widget.dart';

class HadethDetals extends StatefulWidget {
  const HadethDetals({super.key});

  static const String routeName = "hadethDetals";

  @override
  State<HadethDetals> createState() => _HadethDetalsState();
}

class _HadethDetalsState extends State<HadethDetals> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<appprovider>(context);
    var arges = ModalRoute.of(context)!.settings.arguments as ahadeth;
    return Stack(
      children: [
        provider.changethemedate == ThemeMode.dark
            ? Image.asset(
                "assets/images/dark_background.png",
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
              )
            : Image.asset(
                "assets/images/background.png",
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.fill,
              ),
        Scaffold(
          appBar: AppBar(
            title: Text(
              arges.title,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          body: Container(
            decoration: BoxDecoration(
              color: AppColor.primarycolor,
              borderRadius: BorderRadius.circular(20),
            ),
            margin: EdgeInsets.symmetric(
              vertical: MediaQuery.of(context).size.width * 0.2,
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),

            child: ListView.builder(
              itemCount: arges.ahadethcontant.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Text(
                    arges.ahadethcontant[index],

                    style: MyThemData.Lightmode.textTheme.bodySmall,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
