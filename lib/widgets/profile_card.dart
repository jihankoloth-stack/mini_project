import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';

class ProfileCard extends StatelessWidget {
  final String name;
  final Icon icon;
  final IconButton iconButton;
  const ProfileCard({super.key,
  required this.name,
  required this.icon,
 required this.iconButton,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.buttonColor,
     child: ListTile(
      title: Text(name,
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 18
      ),
      ),
      leading: icon,
      iconColor:Colors.white,
      trailing: iconButton,
      // onTap: onTap,
     ),
    );
  }
}