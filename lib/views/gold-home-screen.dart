import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:redesgin_goldapp/controller/goldapp-controller.dart';
import 'package:redesgin_goldapp/utillites/compnents/TextformfieldWidget.dart';
import 'package:redesgin_goldapp/utillites/route/AppRoute.dart';

import 'about-us.dart';
import 'login-screen.dart';

class GoldHomeScreen extends StatelessWidget {
   GoldHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    GoldAppController goldAppController=Get.put(GoldAppController());
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(

        title: Padding(
          padding: const EdgeInsets.only(left: 60),
          child: Row(
            children: [
              Text('Gold',style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.bold,color: Colors.white),),
              Text(' App',style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.bold,color: Colors.orange.shade900),),
            ],
          ),
        ),
        // centerTitle: true,
        backgroundColor: Colors.orangeAccent,
      ),

      drawerEdgeDragWidth: 5,
      drawerDragStartBehavior: DragStartBehavior.down,
      drawer: Drawer(

        backgroundColor: Colors.orangeAccent,
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                color: Colors.orange.shade900
              ),
                currentAccountPicture: CircleAvatar(radius: 25,backgroundImage: AssetImage('assets/profile.jpeg'),),
                accountName: Text('Hamza K Akhtar'), accountEmail: Text('hamzakakhtar.codes@gmail.com')),
            ListTile(
              leading: Icon(Icons.home,color: Colors.orange.shade900,),
              title: Text('Home'),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios_outlined,color: Colors.orange.shade900,)),
              
            ),
            ListTile(
              leading: Icon(Icons.notifications,color: Colors.orange.shade900,),
              title: Text('Notifications'),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios_outlined,color: Colors.orange.shade900,)),

            ),
            ListTile(
              leading: Icon(Icons.settings,color: Colors.orange.shade900,),
              title: Text('Setttings'),
              trailing: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_forward_ios_outlined,color: Colors.orange.shade900,)),

            ),
            ListTile(
              leading: Icon(Icons.person_outline_rounded,color: Colors.orange.shade900,),
              title: Text('About us'),
              trailing: IconButton(onPressed: (){
                Get.to(()=>AboutUs(),transition: Transition.fadeIn,duration: Duration(milliseconds: 500));
              }, icon: Icon(Icons.arrow_forward_ios_outlined,color: Colors.orange.shade900,)),

            ),
            ListTile(
              leading: Icon(Icons.logout,color: Colors.orange.shade900,),
              title: Text('Log Out'),
              trailing: IconButton(onPressed: (){
                Get.offAndToNamed(AppRoute.LoginScreen);
                // Get.to(()=>LoginScreen1());
                // goldAppController.logOut();

              }, icon: Icon(Icons.arrow_forward_ios_outlined,color: Colors.orange.shade900,)),

            ),
          ],
        ),
      ),


///todo:- body
        body:  Stack(
          children: [


          Container(
          decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assets/goldWallpaper.jpeg'),fit: BoxFit.cover)
          ),
          ),
            Container(
              height: 777,
              width: 414,
              decoration: BoxDecoration(
                color: Colors.orangeAccent.shade200.withValues(alpha: 0.5),
                // borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  SizedBox(height: 50,),


                  SizedBox(height: 30,),


                  TextformfieldWidget(hinttext: 'Gold price', controller: goldAppController.goldPriceController,),

                  TextformfieldWidget(hinttext: 'Tola quantity', controller: goldAppController.tolaQuantityController,),

                  TextformfieldWidget(hinttext: 'Gram quantity', controller: goldAppController.gramQuantityController,),

                  TextformfieldWidget(hinttext: 'Ratti quantity', controller: goldAppController.rattiQuantityController,),

                  TextformfieldWidget(hinttext: 'Points quantity', controller: goldAppController.pointsQuantityController,),

                  SizedBox(height: 10,),

                  Obx(()=>Text("Rs= ${goldAppController.isEqual.value.toStringAsFixed(0)}",
                    style: TextStyle(fontSize: 25,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),),),

                  SizedBox(height: 70,),
                      ///todo:- calculate button
                  TextButton(onPressed: (){
                    goldAppController.calculatebutton();
                  }
                      , child: Container(
                          height: 45,
                          width: 250,
                          decoration: BoxDecoration(
                              color: Colors.orange.shade900,
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 38,top: 8),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 50),
                              child: Text('Calculate',
                                style: TextStyle(color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17),),
                            ),
                          ))),
                      SizedBox(height: 10,),
                      ///todo:- clear button
                  TextButton(onPressed: (){
                    Get.defaultDialog(
                      backgroundColor: Colors.orange,
                      buttonColor: Colors.orange.shade900,
                      title: 'Are you sure to clear?',
                      // titleStyle: TextStyle(color: Colors.redAccent),
                      content: Text('Clear all the fields'),
                      actions: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                          TextButton(onPressed: (){
                            Get.back();
                          },child:Text('No',style: TextStyle(color: Colors.orange.shade900),) ,),

                          TextButton(onPressed: (){
                            goldAppController.clearbutton();
                            Get.back();
                          },child:Text('Yes',style: TextStyle(color: Colors.orange.shade900)) ,),

                        ],),
                      ]
                    );
                    // goldAppController.clearbutton();
                  }, child: Container(
                      height: 45,
                      width: 250,
                      decoration: BoxDecoration(
                          color: Colors.orange.shade900,
                          borderRadius: BorderRadius.circular(10)
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 55,top: 8),
                        child: Padding(
                          padding: const EdgeInsets.only(left:50),
                          child: Text('Clear',
                            style: TextStyle(color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 17),),
                        ),
                      )))


                ],
              ),
            ),


          ],
        ),
    );
  }
}
