import 'package:flutter/material.dart';
import 'dart:async';

import 'package:mini_project/Login.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  @override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.push(context,
       MaterialPageRoute(builder: (context)=>Loginpage()));
    },
    
    );
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset("assets/images/Calm Blue Wave Wallpaper.png",
              fit: BoxFit.fill,
              )
              ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/WhatsApp.png",
                width: 110,
                ),
                Text("Daily",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Color(0xFF0D2B78)
                
                ),
                ),
                Text("Session Manager",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Color(0xFF0D2B78)
                  
                ),
                ),
                Text("Learn . Share . Grow",
                style: TextStyle(
                  color: Color(0xFF0D2B78)
                  
                ),
                )
          
              ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}