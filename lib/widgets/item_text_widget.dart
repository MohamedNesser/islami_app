import 'package:flutter/material.dart';
import 'package:islamyapp/screens/quran/soura_details.dart';
import 'package:islamyapp/them_data.dart';

class ItemText extends StatelessWidget {
  String Itemtextname;
  int indexname;

  ItemText({required this.Itemtextname, required this.indexname});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(
          SouraDetails.routeName,
          arguments: Datasuraitem(indexname: indexname, name: Itemtextname),
        );
      },
      child: Text(Itemtextname, style: Theme.of(context).textTheme.bodyMedium),
    );
  }
}

// to bas data from page to page
// first: make a class data (modal)
//secound : make argumants to pass data by class modal(modal)
class Datasuraitem {
  String name;
  int indexname;

  Datasuraitem({required this.name, required this.indexname});
}
