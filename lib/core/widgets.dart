import 'package:flutter/material.dart';
import 'package:practice/core/colors.dart';
import 'package:practice/core/function.dart';

class textformfeild extends StatelessWidget {
  final String label;
  final Widget prefix;

  const textformfeild({super.key, required this.label, required this.prefix});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "please enter a data";
        } else if (!isValidEmail(value)) {
          return "please enter a valid email";
        } else {
          return null;
        }
      },
      obscureText: false,
      decoration: InputDecoration(
        prefix: prefix,

        labelText: label,
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.red),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: AppColors().green),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: AppColors().green),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }
}

class Password extends StatefulWidget {
  @override
  State<Password> createState() => _PasswordState();
}

class _PasswordState extends State<Password> {
  bool visibility_off = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "please enter a password";
        } else {
          return null;
        }
      },
      obscureText: visibility_off,
      decoration: InputDecoration(
        prefix: Icon(Icons.lock),
        suffix: IconButton(
          onPressed: () {
            setState(() {
              visibility_off = !visibility_off;
            });
          },

          icon: Icon(visibility_off ? Icons.visibility_off : Icons.visibility),
        ),
        labelText: "password",
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.red),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: AppColors().green),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: AppColors().green),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }
}
