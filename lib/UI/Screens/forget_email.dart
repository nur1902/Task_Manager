import 'package:flutter/material.dart';
import 'package:task_manager/UI/Screens/get_otp.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/UI/Screens/set_password.dart';

class ForgetEmail extends StatelessWidget {
  const ForgetEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BackgroundDesign(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 200.h),
                  Text(
                    'Your Email Address',
                    style: TextTheme.of(context).titleLarge,
                  ),
                  Text(
                    "A 6 digit verification code will send to your email address",
                  ),
                  TextFormField(decoration: InputDecoration(hintText: 'Email')),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),

                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => get_otp(),));
                      },
                      child: Icon(Icons.arrow_circle_right, size: 35),
                    ),
                  ),


                     Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                      Text("Have account?",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),),
                      TextButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                      }, child: Text(" Sign in"))
                    ],),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
