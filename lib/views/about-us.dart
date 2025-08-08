import 'package:flutter/material.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      body: Stack(
        children: [
          Container(
            height:200,
            width: 414,
            color: Colors.orange.shade900,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 200),
            child: Container(
              height:500,
              width: 414,
              color: Colors.orange,
              child: Column(
                children: [
                  SizedBox(height: 80,),
                  Text('About GoldApp',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                  Text('Gold App is an innovative app desgined to\nsimply your daily tasks with seamless\nit offers fast perfomance, user-friendly navigation,\nand secure data managment to enhance to productivily.',textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,),),
                  SizedBox(height: 20,),
                  Text('About the Developer',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                  Text('Hamza k Akhtar the developer of Gold App, is\na skilled in frontend in flutter development\nHamza aims to createe impactful solutions that makes a different',textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 140,top: 130),
            child: CircleAvatar(radius: 60,backgroundImage: AssetImage('assets/picAoutsUs.jpeg'),),
          ),







        ],
      ),
    );
  }
}
