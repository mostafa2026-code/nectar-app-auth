import 'package:flutter/material.dart';

void pushReplace(BuildContext context, Widget to) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => to),
  );
}




void push(BuildContext context, Widget to) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => to),
  );
}


bool isValidEmail(String email) {
  final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  return regex.hasMatch(email);
}