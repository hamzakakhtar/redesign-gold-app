//
//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class GoldController extends GetxController{
//   TextEditingController tolaPriceController=TextEditingController();
//   TextEditingController tolaQuantityController=TextEditingController();
//   var resulr=0.0.obs;
//   calculateGold(){
//
//     double tolaPrie=double.parse(tolaPriceController.text);
//     double tolaQuantity=double.parse(tolaQuantityController.text);
//
//     resulr.value=tolaQuantity*tolaPrie;
//     Get.snackbar('title', 'message',backgroundColor: Colors.red);
//   }
//   clear()
//   {
//     tolaQuantityController.clear();
//     tolaPriceController.clear();
//     resulr.value=0.0;
//   }
//   nullCheck()
//   {
//
//   }
// }