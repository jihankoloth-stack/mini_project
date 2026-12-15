import 'package:hive/hive.dart';

class AuthServices {
  static var userbox=Hive.box("users");

  // sign up
 static Future<bool> signup(
  String name,
  String eamil,
  String password,
 )async{
 eamil.trim().toLowerCase();

 if(userbox.containsKey(eamil)){
  return false;
 }
 await userbox.put(eamil, {
  "name":name,
  "email":eamil,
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