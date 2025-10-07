import 'package:flutter/material.dart';

import '../../constants/app_color.dart';
import 'appthemetext.dart';

class Morningeveningwidget extends StatefulWidget {

 bool iscilicked;

  bool morninghabits;
  bool isCompleted;

  Morningeveningwidget(
      {required this.isCompleted, required this.morninghabits,required this.iscilicked});

  @override
  State<Morningeveningwidget> createState() => _MorningeveningwidgetState();
}

class _MorningeveningwidgetState extends State<Morningeveningwidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
        width: (MediaQuery.of(context).size.width / 2) - 30,
        height: 160,
        decoration: BoxDecoration(
            color:widget.iscilicked? AppColor.isabelline:Colors.white,
            border: Border.all(color: Colors.white, width: 3),
            borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           widget.morninghabits? Icon(
              Icons.sunny,
              color: AppColor.amber,
              size: 35,
            ):Icon(
             Icons.nightlight_round_rounded,
             color: AppColor.amber,
             size: 35,
           ),
          widget.morninghabits?  Appthemetext(fontSize: 13, text: 'Morning Reflection',color: AppColor.cafe,): Appthemetext(fontSize: 13, text: 'Evening Reflection',color: AppColor.cafe,),
            SizedBox(
              height: 8,
            ),
            widget.isCompleted? Row(
              children: [
                Text(
                  'Completed',
                  style: TextStyle(fontSize: 12, color: AppColor.walnut),
                ),
                Icon(
                  Icons.check_circle,
                  color: AppColor.walnut,
                  size: 13,
                )
              ],
            ): Text(
              'Access your day',
              style: TextStyle(fontSize: 10, color: AppColor.walnut),
            ),
          ],
        ),
      ),
    );
  }
}
