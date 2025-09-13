import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamyapp/widgets/item_hadeth_widget.dart';

import '../../app_color.dart';
import '../../l10n/app_localizations.dart';
import '../../them_data.dart';

class hadethtap extends StatefulWidget {
  static const String routeName = "hadethtap";

  @override
  State<hadethtap> createState() => _hadethtapState();
}

class _hadethtapState extends State<hadethtap> {
  List<ahadeth> ahdethlist = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadahdith();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 1,
          child: Image.asset(
            "assets/images/hadith_header.png",
            fit: BoxFit.fill,
          ),
        ),
        Divider(thickness: 4, color: AppColor.primarycolor),

        Text(
          AppLocalizations.of(context)!.hadeth_name,
          style: MyThemData.Lightmode.textTheme.bodyMedium,
        ),

        Divider(thickness: 4, color: AppColor.primarycolor),
        Expanded(
          flex: 2,
          child: Row(
            children: [
              Expanded(
                child: ahdethlist.isEmpty
                    ? Center(child: CircularProgressIndicator())
                    : ListView.separated(
                        itemCount: ahdethlist.length,
                        separatorBuilder: (context, index) {
                          return Divider(
                            thickness: 2,
                            color: AppColor.primarycolor,
                          );
                        },
                        itemBuilder: (context, index) {
                          return Center(
                            child: ItemhadethText(
                              ahadethlist: ahadeth(
                                title: ahdethlist[index].title,
                                ahadethcontant:
                                    ahdethlist[index].ahadethcontant,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void loadahdith() async {
    String ahadethcontant = await rootBundle.loadString(
      "assets/files/ahadeth.txt",
    );
    List<String> ahadethlist = ahadethcontant.split("#\r\n");
    for (int i = 0; i < ahadethlist.length; i++) {
      List<String> ahadethline = ahadethlist[i].split("\n");
      String title = ahadethline[0];
      ahadethline.removeAt(0);

      ahadeth hadethlist = ahadeth(title: title, ahadethcontant: ahadethline);
      ahdethlist.add(hadethlist);

      setState(() {});
    }
  }
}

//class data of hadeth
