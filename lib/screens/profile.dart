import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.buttonColor,
        title: Text("Profile",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child:Padding(padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                backgroundColor: Color(0xFF001047),
                radius: 70,
                child: Icon(Icons.person,
                color: Colors.white,
                size: 50,
                ),
              ),
            ),
            SizedBox(height: 10,),
            Text("Jihan",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              height: 0.9
            ),
            ),
            Text("Daily Session Manager",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              
            ),
            )

          ],
        ),
        ), 
        ),
    );
  }
}