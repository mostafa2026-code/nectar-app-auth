import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:practice/core/colors.dart';
import 'package:practice/core/function.dart';
import 'package:practice/core/widgets.dart';
import 'package:practice/features/login.dart';

class LocationScreen extends StatelessWidget {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            push(context, Login());
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset("assets/images/location.svg"),
              Text(
                "Select your location ",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff181725),
                ),
              ),
              Text(
                "Swithch on your location to stay in tune with",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff7c7c7c),
                ),
              ),
              Text(
                "what’s happening in your area",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff7c7c7c),
                ),
              ),
              SizedBox(height: 200),
              textformfeild(label: "addreess", prefix: Icon(Icons.location_on)),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (formkey.currentState!.validate()) {}
                      },
                      child: Text(
                        "Submit",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xfffff9ff),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors().green,
                      ),
                    ),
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

//Swithch on your location to stay in tune with
