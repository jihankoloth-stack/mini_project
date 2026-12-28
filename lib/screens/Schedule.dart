
import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/widgets/schedule_card.dart';

class Schedulepage extends StatefulWidget {
  const Schedulepage({super.key});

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
        automaticallyImplyLeading: false,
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
                          enabledBorder:OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1.9
                            )
                          ) ,
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 1.9
                            )
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15)
                          ),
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
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    width: 170,
                  height: 40,
                  
                    child: ElevatedButton(
                      onPressed: (){},
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(15)
                        ),
                        backgroundColor:Colors.white,
                        foregroundColor: Colors.black,
                        side: BorderSide(
                          color: AppTheme.buttonColor,
                          width:1.5
                          
                        ),
                        
                      ),
                       child:Text("Cancel",
                       style: TextStyle(
                        fontWeight: FontWeight.bold,
                       ),
                       )
                    )
                    ),
                    SizedBox(width: 1,),
                  SizedBox(
                    width: 170,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: (){
                        Navigator.pushNamed(context, AppRoutes.bottomnavbar);
                      }, 
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(15)
                        ),
                        backgroundColor: AppTheme.buttonColor,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Save Schedule",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                       ),
                      )
                    )
                    )
                ],
              )
            ]
          ),
        ),
      ),
    );
  }
}
