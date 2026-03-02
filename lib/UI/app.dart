import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/UI/Screens/Sign_up.dart';
import 'package:task_manager/UI/Screens/flash_screen.dart';
import 'package:task_manager/UI/Screens/login.dart';
import 'package:task_manager/UI/Screens/main_nav_bar.dart';
import 'package:task_manager/UI/Screens/update_profile_screen.dart';
class TaskManager extends StatelessWidget {
  const TaskManager({super.key});
  static GlobalKey<NavigatorState> navigator=GlobalKey<NavigatorState>();


  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_ , child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Task Manager',
          // You can use the library anywhere in the app even in theme
          theme: ThemeData(
            colorSchemeSeed: Colors.green,
            //primarySwatch: Colors.blue,


              textTheme: TextTheme(
                titleLarge: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87

                )
              ),
            inputDecorationTheme: InputDecorationTheme(
                fillColor: Colors.white,
                filled: true,
                hintStyle: TextStyle(color: Colors.grey),


                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,

                ),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none
                )

            ),

          ),
          home: child,
          initialRoute: '/flashscreen',

          routes: {
            '/flashscreen': (_) => FlashScreen(),
            '/mainnavbar': (_) => MainNavBar(),
            '/login': (_) => Login(),
            '/signup': (_) => SignUp(),





          },
        );
      },


    );
  }
}
