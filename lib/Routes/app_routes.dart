import 'package:flutter/cupertino.dart';
import 'package:mini_project/screens/BottomNavbar.dart';
import 'package:mini_project/screens/Login.dart';
import 'package:mini_project/screens/category_screen/Quote.dart';
import 'package:mini_project/screens/category_screen/Topic.dart';
import 'package:mini_project/screens/category_screen/international.dart';
import 'package:mini_project/screens/category_screen/national.dart';
import 'package:mini_project/screens/category_screen/selfintro.dart';
import 'package:mini_project/screens/category_screen/tech.dart';
import 'package:mini_project/screens/category_screen/wordoftheday.dart';
import 'package:mini_project/screens/home.dart';
import 'package:mini_project/screens/morningview.dart';
import 'package:mini_project/screens/prl_appabout.dart';
import 'package:mini_project/screens/prl_help.dart';
import 'package:mini_project/screens/prl_mydetails.dart';
import 'package:mini_project/screens/profile.dart';
import 'package:mini_project/screens/signup.dart';
import 'package:mini_project/screens/splash.dart';
import 'package:mini_project/screens/students.dart';

class AppRoutes {
  static String splash="/";
  static String login ="/login";
  static String signup = "/signup";
  static String home ="/home";
  static String quote ="/quote";
  static String topic = "/topic";
  static String selfintro = "/selfintro";                                                                                                                       
  static String wordoftheDay = "/wordoftheDay";                                                                                                                       
  static String nationalnews  = "/nationalnews ";                                                                                                                       
  static String international = "/international";                                                                                                                       
  static String technews  = "/technews";
  static String students  = "/students";                                                                                                                
  static String schedule  = "/schedule";                                                                                                                
  static String profile  = "/profile";                                                                                                                
  static String morningview ="/morningview";
  static String bottomnavbar="/bottomnavbar";
  static String mydetails="/mydetails";
  static String help="/help";
  static String appabout="/appabout";

 static Map<String,WidgetBuilder>routes={
  
  splash:(context) => Splashscreen(),
  login:(context) => Loginpage(),
  signup:(context) => Signup(),
  home:(context) => Home(),
  quote:(context) => Quote(),
  topic:(context) => Topic(),
  selfintro:(context) => Selfintro(),
  wordoftheDay:(context) => Wordoftheday(),
  nationalnews:(context) => National(),
  international:(context) => International(),
  technews:(context) => Tech(),
  morningview:(context) => Morningview(),
  students:(context) => Studentspage(),
  bottomnavbar:(context) => Bottomnavbar(),
  profile:(context) => Profile(),
  mydetails:(context) => PrlMydetails(),
  help:(context) => PrlHelp(),
  appabout:(context) => PrlAppabout(),

 };
}                                                  




