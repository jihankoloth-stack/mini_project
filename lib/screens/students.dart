
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/models/student_model.dart';
import 'package:mini_project/services/student_services.dart';
import 'package:mini_project/widgets/addstudents.dart';

class Studentspage extends StatefulWidget {
  const Studentspage({super.key});

  @override
  State<Studentspage> createState() => _StudentspageState();
}

class _StudentspageState extends State<Studentspage> {
  final service=StudentServices();

  var studentBox=Hive.box<StudentModel>("students");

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
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
           builder: (context){
           return Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              )
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                )
              ],
            ),
           );
           });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
