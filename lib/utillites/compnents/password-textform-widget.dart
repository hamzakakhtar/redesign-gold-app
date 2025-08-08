import 'package:flutter/material.dart';

class PasswordTextFormWidget extends StatelessWidget {
  TextEditingController passwordController;
  VoidCallback ontap;
   var swtich;
   Icon suffixIcon;
  PasswordTextFormWidget({super.key,required this.passwordController,required this.ontap,required this.swtich,this.suffixIcon=Icons()});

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
          onTap: ontap,
          controller: passwordController,
          obscureText: swtich,
          decoration: InputDecoration(
            border: InputBorder.none,
            hoverColor: Colors.red,
            suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.remove_red_eye_outlined,color: Colors.orange.shade900,),),
            hintText: 'Password',
            hintFadeDuration: Duration(seconds: 1),
            hintStyle: TextStyle(color: Colors.orange.shade900),

          ),
        ),
      ),
    );
  }
}
