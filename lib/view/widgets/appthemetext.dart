import 'package:flutter/material.dart';

import '../../constants/app_color.dart';

class Appthemetext extends StatelessWidget {
  double fontSize;
  String text;
  Color color;
   Appthemetext({
     required this.text,
   required this.fontSize,
     required this.color
  }) ;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
          fontFamily: 'PlayfairDisplay',
          fontWeight: FontWeight.w800,
          fontSize:fontSize,
          color: color),
    );
  }
}
