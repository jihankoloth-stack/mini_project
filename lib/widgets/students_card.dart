import 'package:flutter/material.dart';

class StudentsCard extends StatelessWidget {
  final String name;
  final String topic;

  const StudentsCard({
    super.key,
    required this.name,
    required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Color(0xFFEDF5FF),
      child: ListTile(
        leading: Icon(
          Icons.person,
          color: Color(0xFF001047),
        ),

        title: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: Color(0xFF001047),
          ),
        ),

        subtitle: Text(
          topic,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: Color(0xFF001047),
          ),
        ),
      ),
    );
  }
}