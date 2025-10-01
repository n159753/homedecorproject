import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
import 'package:flutter_after_sm/screens/Auth/Widget/LoginForm.dart';
import '../../widgets/ButtonWidget.dart';
import '../../widgets/HeaderWidget.dart';
import '../../widgets/SignUpWithWidget.dart';
import '../../widgets/TextfieldWidget.dart';
import 'SignupScreen.dart';

class LoginScreen extends StatelessWidget {
    LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  String? _email;

  String? _password;

// final TextEditingController _emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HeaderWidget(title: "Log In"),
      backgroundColor: AppColors.white,
     body: Padding(
       padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Spacer(flex: 1,),
          Row(
            children: [
             Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Welcome",
                style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),),

              Text("Please enter your details to proceed.",
              style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 10,),),
              ],
             ),
            ],
          ),

          Spacer(flex: 1,),
          
          LoginForm(),

          SizedBox(height: 8,),

          Text("Forgot Password?",
            style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.w500,
            fontSize: 10,),),
         
Spacer(flex: 1,),
          SignUpWithWidget(
          asktxt: "Don't have an account? ",
           btntxt: 'Sign Up', 
           onPressed: () {  
              Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignupScreen())); },
           ),
 
          Spacer(flex:1,),
        ],
       ),
     ),
    );
  }
}

