import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_manager/UI/Utils/AssetPath.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class BackgroundDesign extends StatelessWidget {

  const BackgroundDesign({super.key, requir, required  this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SvgPicture.asset(AssetPath.backgroundImg,
            fit: BoxFit.fill,
            width: double.infinity,
            height: double.infinity,
          ),
           child,

        ],
      ),

    );
  }
}
