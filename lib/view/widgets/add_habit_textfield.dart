import 'package:firecourse/constants/app_color.dart';
import 'package:flutter/material.dart';
class AddTaskTextField extends StatelessWidget {
  final TextEditingController controller;
  final bool isforDescription;
  const AddTaskTextField({super.key,required this.controller,required this.isforDescription});

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12)
      ),
      margin: EdgeInsets.symmetric(horizontal: 0),
      child: ListTile(
        title: TextFormField(

          maxLines:isforDescription?null: 6,
          controller:controller,
          cursorHeight:!isforDescription? 60:null,
          style: TextStyle(color: Colors.black),

          decoration: InputDecoration(
              counter: Container(),
              hintText: isforDescription?'':null,

              border: isforDescription?InputBorder.none:null,


          ),

        ),
      ),

    );
  }
}
