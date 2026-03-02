import 'package:flutter/material.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/UI/Screens/set_password.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class get_otp extends StatelessWidget {
  const get_otp({super.key});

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
                    'Pin Verification',
                    style: TextTheme.of(context).titleLarge,
                  ),
                  Text(
                    "A 6 digit verification code will send to your email address",
                  ),
                  PinCodeTextField(
                    length: 6,
                    obscureText: false,
                    animationType: AnimationType.fade,
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(5),
                      fieldHeight: 50,
                      fieldWidth: 40,
                      activeFillColor: Colors.white,
                    ),
                    animationDuration: Duration(milliseconds: 300),
                    backgroundColor: Colors.blue.shade50,
                    enableActiveFill: true,

                    onCompleted: (v) {
                      print("Completed");
                    },

                    beforeTextPaste: (text) {
                      print("Allowing to paste $text");
                      //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                      //but you can show anything you want here, like your pop up saying wrong paste format or etc
                      return true;
                    }, appContext: context,
                  ),


                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),

                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => set_password(),));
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
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Login(),));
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
