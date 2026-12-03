import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/widgets/custom_button.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEFF6FF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 150),
              Text(
                "Welcome Back!",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 35,
                  height: 1,
                  color: Color(0xFF1D4ED8),
                ),
              ),
              Text(
                "Sign in to continue",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  height: 0.9,
                  color: Color(0xFF1D4ED8),
                ),
              ),
              SizedBox(height: 80),
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Email Address",
                  label: Text("Email Address"),
                ),
              ),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.key),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  hintText: "Password",
                  label: Text("Password"),
                ),
              ),
              SizedBox(height: 40),
              // SizedBox(
              //   width: double.infinity,
              //   height: 40,
              //   child: ElevatedButton(
              //     onPressed: () {},
              //     child: Text(
              //       "Login",
              //       style: TextStyle(fontWeight: FontWeight.bold),
              //     ),
              //   ),
              // ),
              CustomButton(buttontext: "Login",
              onPressed: (){}
               ),
               SizedBox(height: 20,),
               Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                   Expanded(
                    child:Divider(
                      color:Colors.grey,
                      thickness: 1,
                    ) 
                    ),
                    Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                    child: Text("OR"),
                    ),
                    Expanded(
                      child:Divider(
                        color: Colors.grey,
                        thickness: 1,
                      ),
                       ),

                ],
               ),
               SizedBox(height: 20,),
               SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(onPressed: (){
                  Navigator.pushNamed(context, AppRoutes.signup);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1D4ED8) ,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  )
                ),
                 child:Text("Sign up",
                 style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                 ),
                 ),
                ),
               ),
               SizedBox(height: 5,),
               TextButton(onPressed: (){},
               child:Text("Forgot Psaaword?",
               style: TextStyle(
                color: Color(0xFF192653)
               ),
               ),
                )
            ],
          ),
        ),
      ),
    );
  }
}
