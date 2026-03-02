import 'dart:convert';

import 'package:task_manager/Data/Models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
class AuthController {
   static String _accesstokenkey='token';
   static String _userdatakey='user_data';

   static String ? accesstoken;
   static UserModel ? userData;


   

  static Future saveUserData(UserModel model, String token) async {
      SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
      sharedPreferences.setString(_accesstokenkey, token);
      sharedPreferences.setString(_userdatakey,jsonEncode(model.toJson()) );
      
      accesstoken= token;
      userData= model;

   }

   static Future getUserData() async{
         SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
         String? token= sharedPreferences.getString(_accesstokenkey);

         if(token!=null){
            String? userdata=sharedPreferences.getString(_userdatakey);
            userData=UserModel.fromJson(jsonDecode(userdata!));

         }
   }

   static Future<bool> isUserLoggedIn() async {
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    String ? token= sharedPreferences.getString(_accesstokenkey);
    return token !=null;
   }

   static Future clearUserData() async {
    SharedPreferences sharedPreferences= await SharedPreferences.getInstance();
    sharedPreferences.clear();
   }
}