import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';

class CustomAppbar extends StatelessWidget {
  final String title;
  const CustomAppbar({super.key,
  required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      backgroundColor: AppTheme.primaryColor,
      foregroundColor: Colors.white,
    );
  }
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}