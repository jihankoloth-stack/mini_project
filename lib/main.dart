import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/models/student_model.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  Hive.registerAdapter(StudentModelAdapter());

  await Hive.openBox("Users"); 
  await Hive.openBox("session");
  await Hive.openBox<StudentModel>("students");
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