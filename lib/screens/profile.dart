import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/Theme/app_theme.dart';
import 'package:mini_project/widgets/profile_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Future<void>logout()async{
    final prefe=await SharedPreferences.getInstance();
     await prefe.setBool("isloggedin", false);

     if(!mounted)return;
     Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (route)=>false);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.buttonColor,
        title: Text("Profile",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child:Padding(padding: EdgeInsets.all(10),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                backgroundColor: Color(0xFF001047),
                radius: 70,
                child: Icon(Icons.person,
                color: Colors.white,
                size: 50,
                ),
              ),
            ),
            SizedBox(height: 10,),
            Text("Jihan",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              height: 0.9
            ),
            ),
            Text("Daily Session Manager",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
            ),
            SizedBox(height: 40,),
            ProfileCard(
              name:"My details" ,
               icon: Icon(Icons.person),
               iconButton: IconButton(onPressed: (){
                Navigator.pushNamed(context, AppRoutes.mydetails);
               },
                icon:Icon(Icons.arrow_forward_ios)
                ),
               ),
               SizedBox(height: 20,),
            ProfileCard(
              name:"Help & Support" ,
               icon: Icon(Icons.question_mark),
               iconButton: IconButton(onPressed: (){
                Navigator.pushNamed(context, AppRoutes.help);

               },
                icon:Icon(Icons.arrow_forward_ios)
                ),
               
               ),
               SizedBox(height: 20,),
            ProfileCard(
              name:"About App" ,
               icon: Icon(Icons.info_outline),
               iconButton: IconButton(onPressed: (){
                Navigator.pushNamed(context, AppRoutes.appabout);

               },
                icon:Icon(Icons.arrow_forward_ios)
                ),
               ),
             SizedBox(height: 50,),
             SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(onPressed: (){
                logout();
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
                ),
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white
                
              ),
               child: Text("Logout",
               style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18
               ),
               )
               ),
             )

          ],
        ),
        ), 
        ),
    );
  }
}