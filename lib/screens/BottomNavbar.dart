import 'package:flutter/material.dart';
import 'package:mini_project/screens/Schedule.dart';
import 'package:mini_project/screens/home.dart';
import 'package:mini_project/screens/profile.dart';
import 'package:mini_project/screens/students.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  int currentindex = 0;

  final List<Widget> pages = [
    Home(),
    Studentspage(),
    Schedulepage(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentindex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor:Color(0xFF001047),
        unselectedItemColor: Colors.grey,

        showSelectedLabels: true,
        showUnselectedLabels: false,

        elevation: 10,
        currentIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: "Sutudents"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Schedule",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
