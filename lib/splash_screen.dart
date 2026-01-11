import 'dart:async';

import 'package:contact_app/home_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget{
  static const String routeName = 'splash_screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 2), (){
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
    });
}
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: Color(0xff29384D),
     body:Column(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         Center(child: Image.asset('assets/images/Route_Logo.png')),
       ],
     ),

   );
  }
}