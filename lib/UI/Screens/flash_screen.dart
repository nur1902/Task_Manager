import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/UI/Controller/auth_controller.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/Screens/main_nav_bar.dart';
import 'package:task_manager/UI/Utils/AssetPath.dart';
import 'package:task_manager/UI/Widgets/background_design.dart';

class FlashScreen extends StatefulWidget {
  const FlashScreen({super.key});

  @override
  State<FlashScreen> createState() => _FlashScreenState();
}

class _FlashScreenState extends State<FlashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    moveToNextScreen();
  }
  Future<void> moveToNextScreen() async{
   await Future.delayed(Duration(seconds: 3));

   final bool isLoggedIn = await AuthController.isUserLoggedIn();
   if(isLoggedIn){
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainNavBar(),));

   } else{
     Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => Login(), ) );

   }

  }

  Widget build(BuildContext context) {
    return Scaffold(
      body:BackgroundDesign(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Center(
          child: SvgPicture.asset(AssetPath.logoImg,

          fit: BoxFit.fill,
          width: 80.w,
          height: 50.h,
          ),
        )
        ],
      )
      ),
    );
  }
}
