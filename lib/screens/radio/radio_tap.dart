import 'package:flutter/material.dart';

import '../../them_data.dart';

class radiotap extends StatelessWidget {
  const radiotap({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Center(
          child: Image.asset(
            "assets/images/radio_logo.png",
            height: MediaQuery.of(context).size.height / 4,
            width: MediaQuery.of(context).size.width / 1.2,
            fit: BoxFit.fill,
          ),
        ),
        Text(
          "إذاعة القرآن الكريم",
          style: MyThemData.Lightmode.textTheme.bodyMedium,
        ),
      ],
    );
  }
}
