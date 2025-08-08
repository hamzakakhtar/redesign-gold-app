import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:redesgin_goldapp/utillites/route/AppRoute.dart';
import 'package:redesgin_goldapp/views/about-us.dart';
import 'package:redesgin_goldapp/views/login-screen.dart';
import 'package:redesgin_goldapp/views/privacy-and-policy.dart';

import 'views/gold-home-screen.dart';
import 'views/splash-screen/splash-screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      // home:
      // LoginScreen1()
      initialRoute:AppRoute.splashScreen,
      getPages: AppRoute.getPage

        // CheckBox1()

    );
  }
  }


