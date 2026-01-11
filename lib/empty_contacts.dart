import 'package:contact_app/colors.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class EmptyContacts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/images/empty_list.json'),
            Text(
              'There is No Contacts Added Here',
              style: TextStyle(color: AppColors.gold, fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
