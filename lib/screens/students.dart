import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/services/student_services.dart';
import 'package:mini_project/widgets/addstudents.dart';

class Studentspage extends StatefulWidget {
  const Studentspage({super.key});

  @override
  State<Studentspage> createState() => _StudentspageState();
}

class _StudentspageState extends State<Studentspage> {
  final service=StudentServices();

  var studentBox=Hive.box("students");

  // List<Map<String, String>> addstudents = [
  //   {"name": "Muhammed Jihan"},
  //   {"name": "Scarlett"},
  //   {"name": "Chris Hemsworth"},
  //   {"name": "John Wick"}, 
  //   {"name": "Tony Stark"},
  //   {"name": "Chris Evans"},
  // ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.buttonColor,
        title: Text(
          "Students",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: service.box.listenable(),
                  builder: (context, box, child) {
                    final students=service.list();

                    if (students.isEmpty){
                      return Center(
                        child: Text("students not added yet"),
                      );
                    }
                    return ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        return Addstudents(name: students[index].name);
                      },
                    );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
