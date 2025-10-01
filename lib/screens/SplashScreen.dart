import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';
import 'package:flutter_after_sm/screens/OnBoardingScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import '../Consts/ColorConst.dart';
import '../widgets/HomeWidget.dart';
import 'SecondScreen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
    
      splash: 
     
      Center(
        child: Column(
          
           mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Expanded(
             child: Container(
              height: 300,
              width: 200,
              child: Image.asset(AppImages.WhiteHome,fit: BoxFit.fill,),
             ),
           ),

           Text(
           "HOME",
            style:
            TextStyle(
            fontSize: 35,
            fontWeight: FontWeight.w600,
            color: AppColors.white ,
             letterSpacing: 1,
            height: 0.6,
            ),
          ),
    
          Text(
           "DECOR",
            style:
            TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w400,
            color: AppColors.white ,
            letterSpacing: 10,
            ),
        
          ),


          ],
        ),
      ),
     

      duration: 2000,
      splashTransition: SplashTransition.fadeTransition,
      pageTransitionType: PageTransitionType.fade,
      backgroundColor: AppColors.salmon,
      nextScreen:OnBoardingScreen(), 
     );
  }
}

