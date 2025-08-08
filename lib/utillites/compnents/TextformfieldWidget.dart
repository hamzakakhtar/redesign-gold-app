import 'package:flutter/material.dart';

class TextformfieldWidget extends StatelessWidget {
  String hinttext;
  TextEditingController controller;
   TextformfieldWidget({super.key,required this.hinttext,required this.controller,});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(10),
        ),
        margin: EdgeInsets.symmetric(horizontal: 50,vertical: 5),
        child: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hinttext,
              hintStyle: TextStyle(color: Colors.orange),

            ),
          ),
        ));
  }
}
