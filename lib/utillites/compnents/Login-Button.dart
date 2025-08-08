import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  VoidCallback ontap;
  LoginButton({super.key,required this.ontap});

  @override
  Widget build(BuildContext context) {
    return  Container(
        height: 45,
        width: 350,
        decoration: BoxDecoration(
          color: Colors.orange.shade900,
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextButton(onPressed: ontap, child: Text('Login',
          style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)));
  }
}

//------------------
class ButtonWidget extends StatelessWidget {
  final double height;
  final double width;
  final double textSize;
  final double buttonRadius;
  final Color buttonColor;
  final String buttonText;
  final TextAlign textAlign;
  final VoidCallback onTap;
  const ButtonWidget({super.key,
  this.buttonRadius=10,
  this.textSize=12,
    required this.buttonText,
    required this.onTap,
    this.buttonColor=Colors.orangeAccent,
    this.textAlign=TextAlign.right,
    this.height=40, this.width=155});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(buttonRadius)
        ),
        child: Center(child: Text(
          textAlign: textAlign,
          buttonText,style: TextStyle(
          fontSize: textSize,color: Colors.white
        ),),),
      ),
    );
  }
}
