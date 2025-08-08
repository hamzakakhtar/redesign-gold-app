import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:redesgin_goldapp/utillites/compnents/Login-Button.dart';
import 'package:redesgin_goldapp/utillites/route/AppRoute.dart';
import '../controller/login-controller.dart';


class CheckBox1 extends StatelessWidget {
  const CheckBox1({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController loginController=Get.put(LoginController());
    return Scaffold(
      backgroundColor: Colors.orange,
      body: Stack(
        children: [

          Padding(
            padding:  EdgeInsets.only(left: 30,top: 100),
            child: Container(
              height: 510,
              width: 350,
              color:Colors.orange.shade900 ,
              child: Column(
                children: [

                  SizedBox(height: 10,),
                  Text('Privacy Policy',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,
                  color: Colors.white),),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text('We value your privacy and are committed to protecting your personal information. By checking the box, you agree to the following,'

                           ' Data Collection: We collect information you provide, such as your name, email, or other details entered in the form.'
                           ' Purpose: Your data will be used to [insert purpose, e.g., process your request, send updates, or improve our services.'
                            'Sharing: We do not share your information with third parties, except as required by law or to provide our services.'
                            'Security: We take reasonable measures to protect your data from unauthorized access or misuse.',textScaler: TextScaler.linear(1.1),textAlign: TextAlign.center,),
                  ),

                ],
              ),
            ),
          ),
          Obx(()=>Padding(
            padding:  EdgeInsets.only(top: 550,left: 50),
            child: Checkbox(
                checkColor: Colors.orange.shade900,
                activeColor: Colors.white,
                value: loginController.isChecked.value,
                onChanged: (value){
                  loginController.togleCheckBox();
                }
            ),
          )),


         Padding(
           padding:  EdgeInsets.only(top: 563,left: 100),
           child: Obx(()=>Text('Accept terms and conditions',style: TextStyle(
             color: loginController.isChecked.value?Colors.white:Colors.brown
           ),),)
         ),



         SizedBox(height: 20,),
         Padding(
           padding:  EdgeInsets.only(left: 120,top: 650),
           child: Container(
             child: Obx(()=>loginController.isChecked.value
                 ?ButtonWidget(buttonText: 'Next', onTap: (){
               Get.offAndToNamed(AppRoute.HomeScreen);
             },buttonColor:Colors.orange.shade900,)

                 : ButtonWidget(buttonText: 'Next', onTap: (){},
               buttonColor:Colors.grey ,),),
           ),
         )





        ],
      )
    );
  }
}
