import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';

class CustomButton extends StatelessWidget {
  final String buttontext;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.buttontext,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 45,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: AppTheme.buttonColor,
          foregroundColor: AppTheme.cardColor,
        ),
        child: Text(
          buttontext,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}