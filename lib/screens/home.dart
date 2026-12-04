import 'package:flutter/material.dart';
import 'package:mini_project/widgets/category_button.dart';
import 'package:mini_project/widgets/students_card.dart';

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
            Text(
              "Hello,Admin...",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "manage your today's session easily.",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
        backgroundColor: Color(0xFF192653),
        toolbarHeight: 80,

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.person, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 40,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        SizedBox(width: 1),
                        CategoryButton(title: "Quote"),
                        SizedBox(width: 10),
                        CategoryButton(title: "Topic"),
                        SizedBox(width: 10),
                        CategoryButton(title: "Self Intro"),
                        SizedBox(width: 10),
                        CategoryButton(title: "Word of the Day "),
                        SizedBox(width: 10),
                        CategoryButton(title: "National news"),
                        SizedBox(width: 10),
                        CategoryButton(title: "Inter national news"),
                        SizedBox(width: 10),
                        CategoryButton(title: "Tech news"),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      width: 80,
                      height: 25,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "Apr23,2025",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          "Morning Session",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        Text(
                          "Today’s Morning Activities",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                    TextButton(onPressed: () {}, child: Text("see all")),
                  ],
                ),
                SizedBox(height: 10),

                StudentsCard(name: "Muhammed jihan", topic: "Quote"),
                StudentsCard(
                  name: "Muhammed Asmil",
                  topic: "Topic Presentation",
                ),
                StudentsCard(name: "Riswan", topic: "Self Introduction"),
                StudentsCard(name: "John Wick", topic: "National news"),
                StudentsCard(name: "Tony Stark", topic: "Inter National news"),
                StudentsCard(name: "Chris Evans", topic: "Word of the Day"),
                SizedBox(height: 10),
                // Card(
                // elevation: 3,
                // color: Colors.white,
                // clipBehavior: Clip.antiAlias,

                // ),

                //  Column(
                //   children: [
                //     Container(
                //       color: Color(0xFF192653),
                //       padding: EdgeInsets.all(12),

                //       child: Row(
                //         children: [
                //           Icon(Icons.nightlight_outlined,color: Colors.white,size: 30,),
                //           SizedBox(width: 15,),

                //           Expanded(
                //             child:Column(
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: [
                //                 Text("Evening Session",
                //                 style: TextStyle(
                //                   color: Colors.white,
                //                   fontSize: 15,
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //                 ),
                //                 Text("Discussion Topic",
                //                 style: TextStyle(
                //                   color: Colors.white,
                //                   fontSize: 11,

                //                 ),
                //                 )
                //               ],
                //             )
                //           ),
                //           Container(
                //             padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                //             decoration: BoxDecoration(
                //               color: Colors.white,
                //               borderRadius: BorderRadius.circular(10),
                //             ),
                //             child: Text("Today",
                //             style: TextStyle(
                //               fontSize: 10,
                //               fontWeight: FontWeight.bold,
                //               color: Color(0xFF192653),
                //             ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     )
                //   ],
                // ),
                SizedBox(
                  width: double.infinity,

                  child: Card(
                    elevation: 3,
                    color: Colors.white,
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        // Evening Session Header
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Color(0xFF192653)),
                          child: Row(
                            children: [
                              Icon(
                                Icons.nightlight_outlined,
                                color: Colors.white,
                                size: 35,
                              ),

                              SizedBox(width: 15),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Evening Session",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "Discussion Topic",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  "Today",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF192653),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Evening Session Content
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(12),
                          color: Colors.white,
                          child: Column(
                            children: [
                              // Discussion Topic
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xFFEDF5FF),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.groups_outlined,
                                      size: 25,
                                      color: Color(0xFF192653),
                                    ),

                                    SizedBox(width: 12),

                                    Text(
                                      "Importance of Teamwork",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 10),

                              // Time and Status
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "04:30 PM",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF5F0C8),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text(
                                      "Pending",
                                      style: TextStyle(
                                        color: Color(0xFFB5A83A),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
