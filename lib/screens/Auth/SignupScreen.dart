import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_after_sm/screens/Auth/LoginScreen.dart';
import '../../Consts/ColorConst.dart';
import '../../widgets/ButtonWidget.dart';
import '../../widgets/HeaderWidget.dart';
import '../../widgets/SignUpWithWidget.dart';
import '../../widgets/TextfieldWidget.dart';
import 'Widget/SignUpForm.dart';

class SignupScreen extends StatelessWidget {

 SignupScreen({super.key,});

  final _formKey = GlobalKey<FormState>();

  String? _name;

  String? _email;

  String? _password;

  String? __ConfirmPass;

  String? _DateOfBirth;

  String? _MobileNo;

//  class _SignupScreenState extends State<SignupScreen>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const HeaderWidget(title: "Create Account"),
      backgroundColor: AppColors.white,
      body: Padding(
       padding: const EdgeInsets.symmetric(vertical: 0,horizontal: 20),
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

         
          SignupForm(),

          
          Spacer(flex: 1,),
          
          SignUpWithWidget(asktxt: "Already have an account? ",
           btntxt: 'Log In',
            onPressed: () { Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>LoginScreen()));
                   },
                   ),
         Spacer(flex: 1,)

        ],
       ),
     ),
    );

      
  }
}