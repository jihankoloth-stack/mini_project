import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String name;

  const CategoryCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFD4E4FC),
      child: ListTile(
        title: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: Color(0xFF001047),
          ),
        ),
        leading: Icon(Icons.person),
        trailing: Container(
          width: 80,
          height: 35,
          padding: EdgeInsets.all(0),
          decoration: BoxDecoration(
            color: Color(0xFFC8F0E2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextButton(
            onPressed: () {},
            child: Text(
              "Mark Done",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFF246026),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Completed extends StatelessWidget {
  final String name;
  const Completed({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color(0xFFD4E4FC),
      child: ListTile(
        title: Text(
          name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: Color(0xFF001047),
          ),
        ),
        leading: Icon(Icons.person),
        trailing: Container(
          width: 80,
          height: 35,
          padding: EdgeInsets.all(0),
          decoration: BoxDecoration(
            color: Color(0xFFC8F0E2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextButton(
            onPressed: () {},
            child: Text(
              "Completed",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFF246026),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
