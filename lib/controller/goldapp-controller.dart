import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/gold-home-screen.dart';
import '../views/login-screen.dart';

class GoldAppController extends GetxController{
  var isEqual=0.0.obs;
  TextEditingController goldPriceController=TextEditingController();
  TextEditingController tolaQuantityController=TextEditingController();
  TextEditingController gramQuantityController=TextEditingController();
  TextEditingController rattiQuantityController=TextEditingController();
  TextEditingController pointsQuantityController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();




  void calculatebutton()
  {
    if(goldPriceController.text=='')
    {
      Get.snackbar('', "Enter a price to continue",backgroundColor: Colors.white,colorText: Colors.red);

    }
    else
    {
      if(tolaQuantityController.text=='')
      {
        tolaQuantityController.text='0';
      }
      if(gramQuantityController.text=='')
      {
        gramQuantityController.text='0';
      }
      if(rattiQuantityController.text=='')
      {
        rattiQuantityController.text='0';
      }
      if(pointsQuantityController.text=='')
      {
        pointsQuantityController.text='0';
      }

      double goldPrice=double.parse(goldPriceController.text);
      double tolaQuantity=double.parse(tolaQuantityController.text);
      double gramQuantity=double.parse(gramQuantityController.text);
      double rattiQuantity=double.parse(rattiQuantityController.text);
      double pointsQuantity=double.parse(pointsQuantityController.text);

      //now find price of tola
      double total=goldPrice*tolaQuantity;

      //now we find price of gram
      double perGramPrice=goldPrice/12;
      perGramPrice=perGramPrice*gramQuantity;

      //now find price of ratti
      double perRattiPrice=goldPrice/96;
      perRattiPrice=perRattiPrice*rattiQuantity;

      //now we find price of points
      double perPointPrice=goldPrice/309;
      perPointPrice=perPointPrice*pointsQuantity;


      //final total
      isEqual.value=total+perGramPrice+perRattiPrice+perPointPrice;

    }
  }

  clearbutton()
  {
    goldPriceController.clear();
    tolaQuantityController.clear();
    gramQuantityController.clear();
    rattiQuantityController.clear();
    pointsQuantityController.clear();
    isEqual.value=0;

    showSnackBar(BuildContext context) {
    }

    // showSnackBar(
    //   SnackBar(
    //     content: const Text('All feilds are cleared'),
    //     duration: const Duration(seconds: 3),
    //     backgroundColor: Colors.teal,
    //     behavior: SnackBarBehavior.floating,
    //     action: SnackBarAction(
    //       label: 'Undo',
    //       onPressed: () {
    //         // Handle undo action
    //       },
    //     ),
    //   ),



  }
  logOut()
  {
    Get.to(()=>LoginScreen1());
    emailController.clear();
    passwordController.clear();
  }

}