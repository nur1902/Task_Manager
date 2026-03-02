import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager/Data/Models/user_model.dart';
import 'package:task_manager/Data/Services/api_caller.dart';
import 'package:task_manager/UI/Controller/auth_controller.dart';
import 'package:task_manager/UI/Screens/Sign_up.dart';
import 'package:task_manager/UI/Screens/forget_email.dart';
import 'package:task_manager/UI/Screens/main_nav_bar.dart';
import 'package:task_manager/UI/Utils/ApiUrls.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;



class Login extends StatefulWidget {
   Login({super.key});



  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailcontroller= TextEditingController();
  final TextEditingController _passwordcontroller= TextEditingController();
  final GlobalKey<FormState> _formkey= GlobalKey<FormState>();

  Future<void> _login()async {

    Map<String, dynamic> requestbody={

      "email": _emailcontroller.text,
      "password": _passwordcontroller.text

    };

    final ApiResponse _response= await ApiCaller.postRequest(url: ApiUrls.loginurl, body: requestbody);

    if(_response.isSucces){
        UserModel model= UserModel.fromJson(_response.responsdata['data']);
        String accesstoken= _response.responsdata['token'];
        await AuthController.saveUserData(model, accesstoken);

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Log in Successfully!'),backgroundColor: Colors.green, duration: Duration(seconds: 3),));
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainNavBar(),));


    }else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_response.responsdata['data']),backgroundColor: Colors.red, duration: Duration(seconds: 3),));
      
    }




  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundDesign(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 200.h),

                  Text("Get Started With", style: TextTheme.of(context).titleLarge),

                  SizedBox(height: 15.h),

                  TextFormField(
                    controller: _emailcontroller,
                    validator: (String ? value) {

                      if(value == null || value.isEmpty){
                        return 'please enter your email';
                      }

                      final emailRegExp = RegExp(  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                      if(!emailRegExp.hasMatch(value)){
                        return 'Please enter valid email';
                      }

                      return null;
                    } ,
                    decoration: InputDecoration(
                      hintText: "Email",
                      prefixIcon: Icon(Icons.email),
                    ),
                  ),
                  SizedBox(height: 15.h),
                  TextFormField(
                    controller: _passwordcontroller,
                    validator: (String ?value) {
                      if(value == null || value.isEmpty){
                        return 'please enter your password';
                      }

                      if(value.length <= 6){
                        return 'Enter password more than 6';
                      }

                      return null;

                    },
                    decoration: InputDecoration(
                      hintText: "Password",
                      prefixIcon: Icon(Icons.key),
                    ),
                  ),
                  SizedBox(height: 15.h),

                  Container(

                    width: double.infinity,

                    child: FilledButton(

                      style:FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                      onPressed: () {
                        if(_formkey.currentState!.validate()){
                          _login();
                        }
                      },
                      child: Icon(Icons.arrow_circle_right,size: 35,),
                    ),
                  ),
                  SizedBox(height: 35.h),

                  Center(child: TextButton(onPressed: (){

                   Navigator.push(context, MaterialPageRoute(builder: (context) => ForgetEmail(),));

                  }, child: Text("Forgot Password?", style: TextStyle(color: Colors.grey))) ),
                  SizedBox(height: 10.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp(),));
                      }, child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),)
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _emailcontroller.dispose();
    _passwordcontroller.dispose();
    super.dispose();
  }
}
