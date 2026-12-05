import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String name;

  const new({super.key,
  required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title:Text(name),
        leading: Icon(Icons.person),
        trailing: Container(
          width: 70,
          height: 20,
          decoration:BoxDecoration(
            color: Colors.amber,
          ),
        ),
      ),
    );
  }
}