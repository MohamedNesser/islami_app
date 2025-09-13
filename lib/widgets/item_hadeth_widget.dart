import 'package:flutter/material.dart';
import 'package:islamyapp/screens/hadeth/hadeth_tap.dart';

import '../screens/hadeth/hadeth_details.dart';

class ItemhadethText extends StatelessWidget {
  ahadeth ahadethlist;

  ItemhadethText({required this.ahadethlist});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(HadethDetals.routeName, arguments: ahadethlist);
      },
      child: Text(
        ahadethlist.title,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}

// to bas data from page to page
// first: make a class data (modal)
//secound : make argumants to pass data by class modal(modal)
class ahadeth {
  String title;
  List<String> ahadethcontant;

  ahadeth({required this.title, required this.ahadethcontant});
}
