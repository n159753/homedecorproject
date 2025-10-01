import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';

import '../widgets/ButtonWidget.dart';
import '../widgets/HomeWidget.dart';
import 'Auth/LoginScreen.dart';
import 'Auth/SignupScreen.dart';

class Secondscreen extends StatelessWidget {
  const Secondscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: 
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 0,horizontal: 35),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
        
            children: [
              
               HomeWidget(image: AppImages.SalmonHome,color:AppColors.salmon,),    
              
               Text(
                "www wwww wwww wwwww wwwww wwwww wwwwwww ww",
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.terracotta,
                ),
                textAlign: TextAlign.center,
                softWrap: true,
                maxLines: 2,
                ),
                
              
              SizedBox(height: 30,),
                
               ButtonWidget(
                backColor: AppColors.salmon, 
                txtColor: AppColors.terracotta,
                txt: "Login",
                onPressed: (){
                  Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                ),
                
              SizedBox(height: 10,),
                
                ButtonWidget(
                backColor: AppColors.beige, 
                txtColor: AppColors.brownRosy,
                txt: "Sign Up",
                onPressed: (){
                  Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SignupScreen()),
                  );
                },),
            ],
          ),
        ),
      ),
    );
  }
}

