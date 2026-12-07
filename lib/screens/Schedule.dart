import 'package:flutter/material.dart';

class Schedulepage extends StatefulWidget {
  const new({super.key});

  @override
  State<Schedulepage> createState() => _SchedulepageState();
}

class _SchedulepageState extends State<Schedulepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Schedul"),
      ),
    );
  }
}