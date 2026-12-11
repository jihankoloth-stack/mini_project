import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';

import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3), () {
     checklogin();
    });
  }

  Future<void>checklogin()async{
    final prefe=await SharedPreferences.getInstance();
    final isloggedin=prefe.getBool("isloggedin")??false;

    if(!mounted)return;
    if(isloggedin){
      Navigator.pushReplacementNamed(context, AppRoutes.bottomnavbar);
    }else{
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/Calm Blue Wave Wallpaper.png",
              fit: BoxFit.fill,
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/WhatsApp.png", width: 110),
                Text(
                  "Daily",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Color(0xFF0D2B78),
                    height: 0.9,
                  ),
                ),
                Text(
                  "Session Manager",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Color(0xFF0D2B78),
                    height: 0.9,
                  ),
                ),
                Text(
                  "Learn . Share . Grow",
                  style: TextStyle(color: Color(0xFF0D2B78)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
