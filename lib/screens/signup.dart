import 'package:flutter/material.dart';
import 'package:mini_project/Routes/app_routes.dart';
import 'package:mini_project/services/auth_services.dart';
import 'package:mini_project/widgets/custom_textfield.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final nameController=TextEditingController();
  final emailController=TextEditingController();
  final passwordController=TextEditingController();
  final confirmpasswordController=TextEditingController();


  Future<void>signin()async{
    if(nameController.text.isEmpty||
       emailController.text.isEmpty||
       passwordController.text.isEmpty||
       confirmpasswordController.text.isEmpty
    ){
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Please fill all fields"))
     );
     return;
    }
    if(passwordController.text != confirmpasswordController.text){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("password do not match"))
      );
      return;
    }

    bool result =await AuthServices.signup(
      nameController.text,
       emailController.text,
        passwordController.text
        );


        if(!mounted)return;
        if(result){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Signup successful"))
          );
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        }else{
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Emali alresdy exists"))
          );

        }
        
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:SingleChildScrollView(
          child: Padding(padding:EdgeInsetsGeometry.symmetric(horizontal: 35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 150,),
              Text("Create Account",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 35,
                color: Color(0xFF1D4ED8),
                height: 0.9
              ),
              ),
              Text("Get started with us",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Color(0xFF1D4ED8)
              ),
              ),
             
              SizedBox(height: 40,),
             CustomTextfield(
              controller:nameController ,
              hintText:"Full Name" , 
              prefixIcon:Icons.person,
              labelText: "Full Name",
              ), 
              SizedBox(height: 15,),
             CustomTextfield(
              controller: emailController,
              hintText:"Email Address" , 
              prefixIcon:Icons.person,
              labelText: "Email Address",
              ),
               SizedBox(height: 15
               ,),
             CustomTextfield(
              controller: passwordController,
              hintText:"Password" , 
              obscureText: true,
              prefixIcon:Icons.person,
              labelText: "Password",
              ),
               SizedBox(height: 15
               ,),
             CustomTextfield(
              controller: confirmpasswordController,
              hintText:"Conform Password" , 
              obscureText: true,
              prefixIcon:Icons.person,
              labelText: "Conform Password",
              ),
              SizedBox(height: 30,),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(onPressed: (){
                  // Navigator.pushNamed(context, AppRoutes.login);
                  signin();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1D4ED8),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15
                    )
                  )
                ),
                 child: Text("Sign in",
                 style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18
                 ),
                 )
                 ),
              ),
              SizedBox(height: 3,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 Text("Already have an account?",
                 style: TextStyle(
                  color: Color(0xFF1D4ED8),
                 ),
                 ),
                 TextButton(onPressed: (){
                  Navigator.pushReplacementNamed(context, AppRoutes.login);
                 }, 
                 child:Text("Login") 
                 )
                ],
              )
          
            ],
          ),
           ),
        ) 
        ),
    );
  }
}