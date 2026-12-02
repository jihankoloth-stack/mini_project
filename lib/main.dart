import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/Theme/app_theme.dart';

void main(){
  runApp(JKapp());
}
class JKapp extends StatelessWidget {
  const JKapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}