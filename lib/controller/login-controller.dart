import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:redesgin_goldapp/utillites/route/AppRoute.dart';

import '../views/gold-home-screen.dart';
import '../views/login-screen.dart';
import '../views/privacy-and-policy.dart';

class LoginController extends GetxController{
  var isCorrect=0.obs;
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  var isHide=false.obs;

  var isChecked=false.obs;

  void loging()
  {
      if(emailController.text=="hamza@gmail.com"&&passwordController.text=="12345678")
      {
        // Get.to(()=>GoldHomeScreen);
        // Get.to((naviate)=>GoldHomeScreen);
        Get.offAndToNamed(AppRoute.checkBox1);
        // Get.snackbar('', 'Login successsful! Welcome',backgroundColor: Colors.lightGreen,colorText: Colors.green.shade900);
      }
      else{
        Get.snackbar('','Invalid email or password',backgroundColor: Colors.redAccent,colorText: Colors.black,);
      }
  }

   passwordHide() {

    isHide.value = !isHide.value; // Toggle the boolean value
  }

  togleCheckBox()
  {
    isChecked.value= !isChecked.value;
  }



}