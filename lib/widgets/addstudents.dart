import 'package:flutter/material.dart';

class Addstudents extends StatelessWidget {
  final String name;
  const Addstudents({super.key,required this.name});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color.fromARGB(255, 223, 233, 249),
      elevation: 3,
      child: ListTile(
        title: Text(name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
        leading: CircleAvatar(
          backgroundColor: Color.fromARGB(255, 194, 213, 243),
          child: Icon(Icons.person)
          ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(onPressed: (){}, icon: Icon(Icons.edit)),
            IconButton(onPressed: (){}, icon: Icon(Icons.delete)),
          ],
        ),
      ),
    );
  }
}