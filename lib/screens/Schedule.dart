import 'package:flutter/material.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/widgets/schedule_card.dart';

class Schedulepage extends StatefulWidget {
  const new({super.key});

  @override
  State<Schedulepage> createState() => _SchedulepageState();
}

class _SchedulepageState extends State<Schedulepage> {
  List<Map<String,String>>schedule=[
    {"topics":"Morning Quote"},
    {"topics":"Topic Presentation"},
    {"topics":"Self Introduction"},
    {"topics":"National news"},
    {"topics":"InterNational news"},
    {"topics":"Word of the Day"},
    
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Schedule",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.buttonColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Schedule",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 10),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 218, 227, 241),
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Morning Session",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Text(
                          "27 November 2026 - 09:00 AM",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.calendar_month),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Assign Students to Activities",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              SizedBox(height: 15,),
              Expanded(
                
                child: ListView.builder(
                  itemCount: schedule.length,
                  itemBuilder:(context, index) {
                    return ScheduleCard(topics: schedule[index]["topics"]!);
                  },
                   ),
              ),
              SizedBox(height: 10,),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color:  Color.fromARGB(255, 218, 227, 241),
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 10,),
                    Text("Evening Session",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20
                    ),
                    ),
                    Text("Discussion Topic",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15
                    ),
                    ),
                    SizedBox(height: 10,),
                    SizedBox(
                      width: 350,
                      child: TextField(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Enter your Topic",
                          labelText: "Topic"
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  ElevatedButton(onPressed: (){}, child:Text("Cancel")),
                  ElevatedButton(onPressed: (){}, child: Text("save"))
                ],
              )
            ]
          ),
        ),
      ),
    );
  }
}
