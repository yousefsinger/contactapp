// import 'dart:io';
//
// import 'package:contact_app/custom_text_field.dart';
// import 'package:flutter/material.dart';
//
// class ModelSheetWidget extends StatefulWidget{
//   const ModelSheetWidget({super.key});
//
//   @override
//   State<ModelSheetWidget> createState() => _ModelSheetWidgetState();
// }
//
// class _ModelSheetWidgetState extends State<ModelSheetWidget> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();
//   File? image;
//
//   @override
//   Widget build(BuildContext context) {
//   return Form(key: _formKey,
//       child: Padding(padding: EdgeInsets.only(
//         top: 16,
//         left: 16,
//         right: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom +16
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           CustomTextField(
//               controller: nameController,
//               lable: 'Enter User Name',
//               validator: (value){
//                 if(value == null || value.trim().isEmpty){
//                   return 'Please Enter User Name';
//                 }
//                 return null;
//               }),
//         ],
//       ),),
//   );
//
//   }
// }