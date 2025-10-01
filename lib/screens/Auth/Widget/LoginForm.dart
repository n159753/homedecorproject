// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_after_sm/screens/Auth/LoginScreen.dart';
// import 'package:flutter_after_sm/screens/Auth/LoginScreen.dart';
import 'package:flutter_after_sm/screens/HomeScreen.dart';
import '../../../Consts/ColorConst.dart';
import '../../../widgets/ButtonWidget.dart';
import '../../../widgets/TextfieldWidget.dart';
// import '../../Consts/ColorConst.dart';
// import '../../widgets/ButtonWidget.dart';
// import '../../widgets/HeaderWidget.dart';
// import '../../widgets/SignUpWithWidget.dart';
// import '../../widgets/TextfieldWidget.dart';

class LoginForm extends StatefulWidget {

const  LoginForm({super.key,});

  @override
  State<LoginForm> createState() => _LoginFormState();
}
class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  String? _email;

  String? _password;

  

   void _submitFormLogin() async {
    final isValid = _formKey.currentState!.validate();
    if (isValid) {
      _formKey.currentState!.save();
      await LoginMethod();
                   
    }
  }

  Future<void> LoginMethod() async {

    try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: _email!,
    password: _password!,
  );

  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Login successful: ${credential.user?.email}',
        style: TextStyle(fontSize: 8),),
        backgroundColor: Colors.green,
      ),
    );

  Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Homescreen()),);

} on FirebaseAuthException catch (e) {
  String message;
  if (e.code == 'user-not-found') {
    message='No user found for that email.';
  } 
  else if (e.code == 'wrong-password') {
    message= 'Wrong password provided for that user.';
  }
  else {
      message = 'Login error: ${e.code}';
    }


   ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,style: TextStyle(fontSize: 8),),
        backgroundColor: Colors.red,));
        
}
}


  @override
  Widget build(BuildContext context) {
    return Form(
     key: _formKey, 
      child:Column(
        children: [
          Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             
             TextfieldWidget(
               onchanged: (value) {
               _email = value;
             },
               txthint: 'example@example.com',
               txt: "Email",
               // controller: _emailController,
               emptyText: "E-mail is empty ,write your E-mail",),
                     
             TextfieldWidget(
               onchanged: (value) {
               _password = value;
             },
               txthint: '.........',
               txt: "Password",
               isPassword: true,
               // controller: _passwordController,
               emptyText: "Password is empty ,write your Password",
           ),         
           ],
          ),
    
    SizedBox(height: 20,),
           ButtonWidget(
             backColor: AppColors.salmon, 
             txtColor: AppColors.terracotta,
               txt: 'Log In',
               onPressed: () { 
                 _submitFormLogin();
                 
                 print("login is clicked");
                },
           ),
        ],
      ),  
    
     );
  }
}