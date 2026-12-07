import 'package:flutter/material.dart';

class Morning extends StatelessWidget {
  final String name;
  final String topic;
  const Morning({super.key,
  required this.name,
  required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Color(0xFFD4E4FC),
     child: ListTile(
      title: Text(name,
      style: TextStyle(
        fontWeight: FontWeight.bold,
      ),
      ),
      subtitle: Text(topic,
      style: TextStyle(fontWeight: FontWeight.bold,
      ),
     ),
      leading: Icon(Icons.person),
    )
    );
  }
}