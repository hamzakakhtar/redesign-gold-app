//
//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:redesgin_goldapp/controller/gold_controller.dart';
// import 'package:redesgin_goldapp/utillites/compnents/Login-Button.dart';
// import 'package:redesgin_goldapp/utillites/compnents/TextformfieldWidget.dart';
//
// class GoldView extends StatelessWidget {
//   const GoldView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     GoldController goldController=Get.put(GoldController());
//     return Scaffold(
//       floatingActionButton: FloatingActionButton(onPressed: (){
//
//         goldController.clear();
//       }),
//       backgroundColor: Colors.orangeAccent,
//       body: Column(children: [
//         SizedBox(height: 20,),
//         TextformfieldWidget(hinttext: 'Tola Price', controller: goldController.tolaPriceController),
//         TextformfieldWidget(hinttext: 'Tola Quantity', controller: goldController.tolaQuantityController),
//         ButtonWidget(buttonText: 'Calculate',buttonColor: Colors.white,onTap: (){
//           goldController.calculateGold();
//         },),
//         SizedBox(height: 20,),
//         Obx(()=>Text(goldController.resulr.value.toString()))
//       ],),
//     );
//   }
// }
