import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/services/auth_services.dart';
import 'package:mini_project/widgets/custom_button.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final emailcontrollr=TextEditingController();
  final passwordcontroller=TextEditingController();

  Future<void>login()async{
  final email=emailcontrollr.text;
  final password=passwordcontroller.text;

   if (email.isEmpty||password.isEmpty){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("please enter all details"))
      );
      return;
      
   }
   bool result=AuthServices.login(email, password);
   if (result){
    var sessionBox=Hive.box("session");
    await sessionBox.put("email", email.trim().toLowerCase());

    Navigator.pushReplacementNamed(context, AppRoutes.bottomnavbar);
   }else{
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Invaild email or password"))
    );
   }
  // if(emali=="jihan"&&password=="123"){
  //   final prefr=await SharedPreferences.getInstance();
  //   await prefr.setBool("isloggedin", true);

  // if(!mounted)return;
  //  Navigator.pushReplacementNamed(context, AppRoutes.bottomnavbar);

  // }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEFF6FF),
      body: SafeArea(
        child: SingleChildScrollView(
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
                  controller: emailcontrollr,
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
                  controller: passwordcontroller,
                  obscureText: true,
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
                CustomButton(buttontext: "Login",
                onPressed: (){
                  login();
                }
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
      ),
    );
  }
}
