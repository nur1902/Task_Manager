import 'package:flutter/material.dart';
import 'package:task_manager/UI/Screens/main_nav_bar.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class set_password extends StatelessWidget {
  const set_password({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: BackgroundDesign(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    'Set Password',
                    style: TextTheme.of(context).titleLarge,
                  ),
                  Text(
                    "Minimum length password 8 characters with Latter and number combination",
                  ),
                  TextFormField(
                      decoration: InputDecoration(hintText: 'Password')),
                  SizedBox(height: 15,),
                  TextFormField(
                      decoration: InputDecoration(hintText: 'Confirm Password')),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),

                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainNavBar(),));
                      },
                      child: Text("Confirm",style: TextStyle(fontSize: 25),),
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

