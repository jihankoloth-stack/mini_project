import 'package:flutter/material.dart';
import 'package:mini_project/widgets/category_card.dart';

class Wordoftheday extends StatefulWidget {
  const Wordoftheday({super.key});

  @override
  State<Wordoftheday> createState() => _WordofthedayState();
}

class _WordofthedayState extends State<Wordoftheday> {
  List<Map<String, String>> students = [
    {"name": "jihan"},
    {"name": "Ashmil"},
    {"name": "Scarlett"},
  ];
 List<Map<String, String>> completed = [
    {"name": "John Wick"},
    {"name": "Chris Evans"},
    {"name": "Riswan"},

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Word of the Day",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF192653),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Container(
                height: 50,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xFFD4E4FC),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.menu_book, size: 30),
                    SizedBox(width: 5,),

                    Row(
                      children: [
                        Text(
                          "Word of the Day",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(width: 115),

                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 3,
                            vertical: 2,
                          ),
                          width: 75,
                          // height: 30,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "3/10 Done",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Students Who Need to Speak",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                  ),
                  TextButton(onPressed: () {}, child: Text("See all")),
                ],
              ),
              SizedBox(height: 10),
              //  CategoryCard(name: "jihan"),
              //  CategoryCard(name: "jihan"),
              Expanded(
                child: ListView.builder(
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    return CategoryCard(name: students[index]["name"]!);
                  },
                ),
              ),
              SizedBox(height: 5),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10)
                ),
                child: Row(
                  
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 9)),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 13,
                      child: Icon(Icons.check, color: Colors.white, size: 20),
                    ),
                    SizedBox(width: 5),
              
                    Text(
                      "Completed Students",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Expanded(
                child:ListView.builder(
                  itemCount: completed.length,
                  itemBuilder: (context, index) {
                    return Completed(name:completed[index]["name"]! );
                  },
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }
}