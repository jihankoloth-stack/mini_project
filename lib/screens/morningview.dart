import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/widgets/morning.dart';

class Morningview extends StatefulWidget {
  const Morningview({super.key});

  @override
  State<Morningview> createState() => _MorningviewState();
}

class _MorningviewState extends State<Morningview> {
  List<Map<String, String>> students = [
    {"name": "Muhammed Jihan", "topic": "Quote"},
    {"name": "Scarlett", "topic": "Topic Presentation"},
    {"name": "Chris Hemsworth", "topic": "Self Introduction"},
    {"name": "John Wick", "topic": "National news"},
    {"name": "Tony Stark", "topic": "Inter National news"},
    {"name": "Chris Evans", "topic": "Word of the Day"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Morning Session",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.buttonColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Text(
                "Today’s Morning Activities",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    return Morning(
                      name: students[index]["name"]!,
                      topic: students[index]["topic"]!,
                    );
                  },
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.bottomnavbar);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.buttonColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                  ),
                  child: Text(
                    "Finish",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
