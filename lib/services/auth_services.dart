import 'package:hive/hive.dart';

class AuthServices {
  static var userbox=Hive.box("users");

  // sign up
 static Future<bool> signup(
  String name,
  String email,
  String password,
 )async{
 email=email.trim().toLowerCase();

 if(userbox.containsKey(email)){
  return false;
 }
 await userbox.put(email, {
  "name":name,
  "email":email,
  "password":password,
 });
 return true;
 }

//  login
static bool login(
  String email,
  String password,
){
  email = email.trim().toLowerCase();

  var user=userbox.get(email);

  if (user !=null && user["password"]==password){
    return true;
  }
  return false;
}

}