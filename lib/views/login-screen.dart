import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:redesgin_goldapp/controller/login-controller.dart';
import 'package:redesgin_goldapp/utillites/compnents/Login-Button.dart';
import 'package:redesgin_goldapp/utillites/compnents/email-textform-widget.dart';
import 'package:redesgin_goldapp/utillites/compnents/password-textform-widget.dart';

import 'gold-home-screen.dart';

class LoginScreen1 extends StatelessWidget {
  const LoginScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController loginController=Get.put(LoginController());
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Container(
              height: 866,
              width: 414,
              decoration: BoxDecoration(
                color: Colors.orange
              ),
              child: Column(
                children: [
                  SizedBox(height: 200,),

                  Padding(
                    padding: const EdgeInsets.only(left: 90,),
                    child: Row(
                      children: [
                        Text('Gold',style: TextStyle(fontSize: 50,
                            fontWeight: FontWeight.bold,color: Colors.white),),
                        Text(' App',style: TextStyle(fontSize: 50,
                            fontWeight: FontWeight.bold,color: Colors.orange.shade900),),
                      ],
                    ),
                  ),
                  SizedBox(height: 200,),


                  EmailTextFormWidget(emailController: loginController.emailController,),

                  SizedBox(height: 10,),

                Obx(()=> PasswordTextFormWidget(passwordController: loginController.passwordController,
                  swtich: loginController.isHide.value,
                  ontap: (){
                    loginController.passwordHide();
                  },),),




                  SizedBox(height: 50,),

                  LoginButton(ontap: (){
                    // Get.to(()=>GoldHomeScreen());
                    // Get.to((page)=>loginController.loging(Builder,context),transition: Transition.zoom,duration: Duration(seconds: 1));
                    // loginController.loging(Builder,context);
                    loginController.loging();
                    // loginController.showSnackBar(context);

                 },),



                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
