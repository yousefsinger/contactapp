import 'dart:io';

import 'package:contact_app/colors.dart';
import 'package:contact_app/empty_contacts.dart';
import 'package:contact_app/input_card.dart';
import 'package:flutter/material.dart';
import 'contact.dart';
import 'custom_text_field.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset(
              'assets/images/Route_Logo.png',
              height: MediaQuery.of(context).size.height * 0.05,
            ),
          ),
          if (Contact.contacts.isEmpty)
            EmptyContacts()
          else
            Expanded(
              child: Container(
                color: Colors.red,
              ),
            )
        ],
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showModelButtonSheet();
        },
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.darkBlue,
        child: Icon(
          Icons.add,
        ),
      ),
    );
  }

  void _showModelButtonSheet() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();
    File? image;

    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      backgroundColor: AppColors.darkBlue,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(40),
        topRight: Radius.circular(40),
      )),
      builder: (context) => Container(
        margin: EdgeInsets.all(16),
        child: Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Wrap(
            children: [
             InputCard(nameController: nameController,
                 emailController: emailController,
                 phoneController: phoneController,
                 image: image),
              CustomTextField(
                textInputType: TextInputType.text,
                  controller: nameController,
                  lable: 'PLease Enter Name',
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'PLease Enter Name'
                      : null),
              CustomTextField(
                textInputType: TextInputType.emailAddress,
                controller: emailController,
                  lable: 'PLease Enter Email',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty){
                      return 'PLease Enter Email';
                    }
                    else if (!RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                        .hasMatch(value)){
                      return "Please enter a valid email";
                    }
                    else {
                      return null;
                    }
                  },),
              CustomTextField(
                textInputType: TextInputType.phone,
                controller: phoneController,
                lable: 'PLease Enter Phone',
                validator: (value) {
                  if (value == null || value.trim().isEmpty){
                    return 'PLease Enter Phone';
                  }
                  else if (!RegExp(
                      r'^\+?[0-9]{10,15}$')
                      .hasMatch(value)){
                    return "Please enter a valid Phone";
                  }
                  else {
                    return null;
                  }
                },),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.darkBlue,
                        textStyle:
                            TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        )),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Enter User'),
                        ],
                      ),
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
