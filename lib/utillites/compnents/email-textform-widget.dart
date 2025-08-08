import 'package:flutter/material.dart';

class EmailTextFormWidget extends StatelessWidget {
  TextEditingController emailController;
   EmailTextFormWidget({super.key,required this.emailController});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      margin: EdgeInsets.symmetric(horizontal: 30),
      child: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: TextFormField(
          controller: emailController ,
          decoration: InputDecoration(
            border: InputBorder.none,
            hoverColor: Colors.red,
            hintText: 'Email or username',
            hintFadeDuration: Duration(seconds: 1),
            hintStyle: TextStyle(color: Colors.orange.shade900),

          ),
        ),
      ),
    );
  }
}
