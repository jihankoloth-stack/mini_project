import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;
  final String labelText;
  final TextEditingController controller;
  const CustomTextfield({super.key,
  required this.hintText,
  required this.prefixIcon,
  this.obscureText=false,
  required this.labelText,
  required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller:controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: Icon(prefixIcon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        )
      ),
    );
  }
}