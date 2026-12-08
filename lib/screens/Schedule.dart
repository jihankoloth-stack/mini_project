import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';

class Schedulepage extends StatefulWidget {
  const new({super.key});

  @override
  State<Schedulepage> createState() => _SchedulepageState();
}

class _SchedulepageState extends State<Schedulepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(
      title: Text("Schedul",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      ),
      centerTitle: true,
      backgroundColor: AppTheme.buttonColor,
      ),
      body: SafeArea(child: Padding(padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text("Create Schedule",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
        ),
        SizedBox(height: 10,),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.amber,
          ),
          
          child: Column(
            children: [
              SizedBox(height: 20,),
              Text("Morning Session",
              style: TextStyle(),
              ),
              Text("27 November 2026 - 09:00 AM"),
            ],
          ),
        )

        ],
      ),
      )
      ),
      );
  }
}
