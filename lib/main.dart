import 'package:flutter/material.dart';
import 'package:practice/features/Signin.dart';
import 'package:practice/features/login.dart';
import 'package:practice/features/splash.dart';

void main() {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Splash());
  }
}
