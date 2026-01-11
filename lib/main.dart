import 'package:contact_app/home_screen.dart';
import 'package:contact_app/splash_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(ContactApp());
}
class ContactApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     home: SplashScreen(),
     routes: {
       SplashScreen.routeName : (context)=> SplashScreen(),
       HomeScreen.routeName : (context)=> HomeScreen(),

     },
   );
  }

}