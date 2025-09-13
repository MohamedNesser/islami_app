import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamyapp/app_color.dart';
import 'package:islamyapp/provider/provider_language.dart';
import 'package:islamyapp/them_data.dart';
import 'package:provider/provider.dart';

import '../../widgets/item_text_widget.dart';

class SouraDetails extends StatefulWidget {
  static const String routeName = "Soura_Detalis";

  @override
  State<SouraDetails> createState() => _SouraDetailsState();
}

class _SouraDetailsState extends State<SouraDetails> {
  List<String> verss = [];

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<appprovider>(context);
    Datasuraitem args =
        ModalRoute.of(context)!.settings.arguments as Datasuraitem;
    if (verss.isEmpty) {
      loadFile(args.indexname);
    }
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
              args.name,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          body: verss.isEmpty
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primarycolor,
                  ),
                )
              : Container(
                  decoration: BoxDecoration(
                    color: AppColor.primarycolor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  margin: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.width * 0.2,
                    horizontal: MediaQuery.of(context).size.height * 0.02,
                  ),
                  // height: MediaQuery.of(context).size.height*.45,
                  // width: MediaQuery.of(context).size.width/1,
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return Divider(thickness: 2, color: Color(0xffffffff));
                    },
                    itemCount: verss.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20),
                        child: Text(
                          "${verss[index]} (${index + 1})",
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

  void loadFile(int index) async {
    String content = await rootBundle.loadString(
      "assets/files/${index + 1}.txt",
    );
    List<String> lines = content.split("\n");
    for (int i = 0; i < lines.length; i++) {
      print(lines.length);
    }
    verss = lines;
    setState(() {});
  }
}
