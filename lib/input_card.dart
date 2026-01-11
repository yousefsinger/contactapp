import 'dart:io';

import 'package:contact_app/colors.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class InputCard extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final File? image;
  const InputCard(
      {required this.nameController,
      required this.emailController,
      required this.phoneController,
      required this.image,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          SizedBox(
              width: MediaQuery.of(context).size.width * 0.3,
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(width: 2, color: AppColors.gold)),
                  child: image == null
                      ? Lottie.asset('assets/images/image_picker.json')
                      : Image.file(image!),
                ),
              )),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder(
                      valueListenable: nameController,
                      builder: (context, value, child) => Text(
                            value.text.isEmpty ? 'User Name' : value.text,
                            style:
                                TextStyle(fontSize: 16, color: AppColors.gold),
                          )),
                  const Divider(
                    color: AppColors.gold,
                  ),
                  ValueListenableBuilder(
                      valueListenable: emailController,
                      builder: (context, value, child) => Text(
                            value.text.isEmpty ? 'example@example' : value.text,
                            style:
                                TextStyle(fontSize: 16, color: AppColors.gold),
                          )),
                  Divider(
                    color: AppColors.gold,
                  ),
                  ValueListenableBuilder(
                      valueListenable: phoneController,
                      builder: (context, value, child) => Text(
                            value.text.isEmpty ? '+200000000000' : value.text,
                            style:
                                TextStyle(fontSize: 16, color: AppColors.gold),
                          )),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
