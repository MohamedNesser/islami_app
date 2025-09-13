import 'package:flutter/material.dart';
import 'package:islamyapp/app_color.dart';

class SebhaTap extends StatefulWidget {
  static const String routeName = "SebhaTap";

  @override
  State<SebhaTap> createState() => _SebhaTapState();
}

class _SebhaTapState extends State<SebhaTap> {
  int counter = 0;
  int tsapehindex = 0;

  void addnumber() {
    counter++;
    if (counter == 34) {
      counter = 0;
      tsapehindex = (tsapehindex + 1) % tsapeh.length;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Image.asset("assets/images/logo_sepha.png", fit: BoxFit.fill),
            Text("عدد التسبيحات"),
            Container(
              child: Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    height: MediaQuery.of(context).size.height / 10,
                    width: MediaQuery.of(context).size.height / 14,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: AppColor.primarycolor,
                    ),
                    child: Center(
                      child: Text("$counter", style: TextStyle(fontSize: 30)),
                    ),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      addnumber();
                      setState(() {});
                    },
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(
                        Color(0xffdaa04b),
                      ),
                    ),
                    child: Text(
                      "${tsapeh[tsapehindex]}",
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> tsapeh = [
    "سبحان الله ",
    "الحمد لله",
    "لا اله الا الله",
    "الله اكبر",
  ];
}
