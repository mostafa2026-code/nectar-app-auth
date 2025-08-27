import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:practice/core/colors.dart';
import 'package:practice/core/function.dart';
import 'package:practice/features/login.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 3), () {
        pushReplace(context, Login());
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().green,
      body: Center(child: SvgPicture.asset("assets/images/logo.svg")),
    );
  }
}
