import 'package:flutter/material.dart';
import 'package:mini_project/splash.dart';

void main(){
  runApp(JKapp());
}
class JKapp extends StatelessWidget {
  const JKapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Splashscreen(),
    );
  }
}