import 'package:flutter/material.dart';

import '../../constants/app_color.dart';
class AppTextField extends StatelessWidget {
  TextEditingController controller;
   String hinttext;
    AppTextField({required this.controller,required this.hinttext});
  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColor.walnut.withOpacity(0.2),

      ),
      child: TextField(

        controller: controller,
        cursorColor: Colors.black54,

        decoration: InputDecoration(

          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),borderSide: BorderSide(color: Colors.transparent)),
          labelText: hinttext,
             labelStyle: TextStyle(
               color: AppColor.walnut.withOpacity(1),
             ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),


          ),
        ),
      ),
    );
  }
}
