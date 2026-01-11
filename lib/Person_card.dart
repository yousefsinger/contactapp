import 'package:contact_app/colors.dart';
import 'package:flutter/material.dart';

class PersonCard extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return Container(
     margin: EdgeInsets.all(10),
     decoration:BoxDecoration(
       borderRadius: BorderRadius.circular(16),
       color: AppColors.gold

     ) ,
   );
  }

}