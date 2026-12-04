import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Hello,Admin...",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold
        ),
        ),
        Text("manage your today's session easily.",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
           fontSize: 15
        ),
        )
      ],
     ), 
      backgroundColor: Color(0xFF192653),
      toolbarHeight: 80,
      
      actions: [
        IconButton(onPressed: (){},
         icon: Icon(Icons.person,
         color: Colors.white,
         )
         )
      ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child:Padding(padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Row(
                children: [
                  
                ],
              )
            ],
          ),
          ) 
        ),
      ),
    );
  }
}