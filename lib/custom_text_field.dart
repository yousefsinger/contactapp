import 'package:contact_app/colors.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget{
  TextEditingController controller;
  String lable ;
  String? Function(String?) validator ;
    TextInputType textInputType ;
  CustomTextField({super.key, required this.controller ,
    required this.lable ,
    required this.validator,
    required this.textInputType
 });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: controller,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          style: TextStyle(color: Colors.white),
          keyboardType: textInputType,
          decoration: InputDecoration(
            labelText: lable,
            labelStyle: TextStyle(color: Colors.white),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: AppColors.gold)
            ),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.gold)
              ),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.red)
            ),
            focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: Colors.red)
            ),
          ),
          validator: (value) => validator(value!),

        ),
        SizedBox(height: 16,)
      ],
    );
  }

}