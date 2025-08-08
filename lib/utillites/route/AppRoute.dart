import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:redesgin_goldapp/views/about-us.dart';
import 'package:redesgin_goldapp/views/gold-home-screen.dart';
import 'package:redesgin_goldapp/views/login-screen.dart';
import 'package:redesgin_goldapp/views/splash-screen/splash-screen.dart';

import '../../views/privacy-and-policy.dart';

class AppRoute
{
  static String splashScreen='/';
  static String LoginScreen='/LoginScreen';
  static String checkBox1='/CheckBox1';
  static String HomeScreen='/HomeScreen';
  static String AboutUsScreen='/AboutUsScreen';

  static final getPage=[
    GetPage(name: splashScreen, page: ()=>SplashScreen()),
    GetPage(name: LoginScreen, page: ()=>LoginScreen1()),
    GetPage(name: checkBox1, page: ()=>CheckBox1()),
    GetPage(name: HomeScreen, page: ()=>GoldHomeScreen()),
    GetPage(name: AboutUsScreen, page: ()=>AboutUs()),
  ];
}