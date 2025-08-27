import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:practice/core/colors.dart';
import 'package:practice/core/function.dart';
import 'package:practice/core/widgets.dart';
import 'package:practice/features/login.dart';
import 'package:practice/location.dart';

class SignUp extends StatefulWidget {
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [SvgPicture.asset("assets/images/carrot.svg")],
              ),
              Text(
                "Sign up",
                style: TextStyle(
                  color: Color(0xff181725),
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Enter your credential to continue ",
                style: TextStyle(
                  color: Color(0xff7c7c7c),
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              textformfeild(label: "username", prefix: Icon(Icons.person)),
              SizedBox(height: 10),
              textformfeild(label: "email", prefix: Icon(Icons.email)),
              SizedBox(height: 10),
              Password(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text("forget the password?"),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (formkey.currentState!.validate()) {
                          push(context, LocationScreen());
                        }
                      },
                      child: Text("sign up "),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors().green,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account ?"),
                  TextButton(
                    onPressed: () {
                      pushReplace(context, Login());
                    },
                    child: Text("Log in "),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
