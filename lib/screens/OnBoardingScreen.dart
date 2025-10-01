import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';
import 'package:flutter_after_sm/screens/CustomPageView.dart';
import 'package:flutter_after_sm/screens/SecondScreen.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/ButtonWidget.dart';
import '../widgets/CustomIndicator.dart';
import '../widgets/HomeWidget.dart';
import 'Auth/LoginScreen.dart';
import 'Auth/SignupScreen.dart';

class OnBoardingScreen extends StatefulWidget {
  
  const OnBoardingScreen({super.key, });

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController? pageController;

  @override
  void initState() {
    pageController=PageController(
      initialPage: 0);
      pageController!.addListener(() {
      setState(() {}); 
          
        });
      
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomPageView(pagecontroller: pageController,),
        Positioned(
        bottom: MediaQuery.of(context).size.height*0.08,
         left: MediaQuery.of(context).size.width*0.03,
        child: CustomIndicator(dotindex: pageController!.hasClients? pageController?.page:0),
      ),
        
        Positioned(
          top: MediaQuery.of(context).size.height*0.05,
          right: MediaQuery.of(context).size.width*0.01,
          child: Visibility(
            visible:pageController!.hasClients? (pageController?.page==3? false: true):true,
            child: Row(
              children: [
                Text("Skip",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColors.orangeDark,
                  fontWeight: FontWeight.w400
                ),),
            
                IconButton(
                icon: Image.asset(AppImages.skipicon),
                onPressed: (){
                  Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>  Secondscreen()));
                }
                  ),
              ],
            ),
          ),
        ),

        Positioned(
          bottom: MediaQuery.of(context).size.height*0.08,
          right: MediaQuery.of(context).size.width*0.04,
          child: ButtonWidget(
            backColor: AppColors.salmon,
            txtColor: AppColors.terracotta,
            txt:pageController!.hasClients? (pageController?.page==3?"Get Started": "Next"):"Next" ,
            size: Size(120, 45),
             onPressed:(){
              if (pageController!.hasClients) {
              if (pageController?.page == 3) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>  Secondscreen()),
                );
              } else {
                pageController!.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              }
             }})),
      ],
    );
   
  }
}



