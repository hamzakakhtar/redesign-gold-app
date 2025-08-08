import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:redesgin_goldapp/utillites/route/AppRoute.dart';
import 'package:redesgin_goldapp/views/login-screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 3),(){
      Get.offAndToNamed(AppRoute.LoginScreen);
    });
    return Scaffold(
      backgroundColor: Colors.orange,
      body:  Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Gold',style: TextStyle(fontSize: 50,
                fontWeight: FontWeight.bold,color: Colors.white),),
            Text(' App',style: TextStyle(fontSize: 50,
                fontWeight: FontWeight.bold,color: Colors.orange.shade900),),
          ],
        ),
      ),
    );
  }
}
