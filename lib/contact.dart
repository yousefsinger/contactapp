import 'dart:io';

class Contact{
  String userName;
  String userEmail;
  String userPhone;
  File image;
 Contact({required this.userName ,
   required this.userEmail ,
   required this.userPhone,
   required this.image});
  static List<Contact> contacts = [];

}
