import 'package:flutter/material.dart';

class StudentsCard extends StatelessWidget {
  final String name;
  final String topic;
  const StudentsCard({super.key,
  required this.name,
  required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Color(0xFF192653),
      child: ListTile(
        leading: Icon(Icons.person,color: Colors.white,),
      title: Text(name,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 15,
        color: Colors.white,
      ),
      ),
      subtitle: Text(topic,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13,
        color: Colors.white,
      ),
      ),
      ),
      );
    
  }
}