import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';

class ScheduleCard extends StatefulWidget {
  final String topics;
  const ScheduleCard({super.key,
  required this.topics,
  });

  @override
  State<ScheduleCard> createState() => _ScheduleCardState();
}

class _ScheduleCardState extends State<ScheduleCard> {
  
  String? selectedStudent;
  
  List<String>students=[
    "Anu",
    "Muhammed Jihan",
    "Riswan",
    "Asmil",
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.symmetric(
        horizontal:10 ,
        vertical: 5
      ),
      width: double.infinity,
      height: 75,
      decoration: BoxDecoration(
        color: Color(0xFFD4E4FC),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Text(widget.topics,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppTheme.buttonColor
          ),
          ),
          SizedBox(height: 2,),
          Container(
            height: 35,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white
            ),
            child: DropdownButton<String>(
              value: selectedStudent,
              hint: Row(children:[ 
                SizedBox(width: 10,),
                Text("SelectStudent")
                ]
                ),
              isExpanded: true,
              underline: SizedBox(),
              items:students.map((student){
                return DropdownMenuItem(
                  value: student,
                  child: Row(
                    children: [
                      SizedBox(width: 10,),
                      Text(student),
                    ],
                  ),
                );
              }) .toList(),
              onChanged: ((value) {
                setState(() {
                  selectedStudent=value;
                });
              }
              ),
                  ),
          ),
        ],
      ),
    );
  }
}