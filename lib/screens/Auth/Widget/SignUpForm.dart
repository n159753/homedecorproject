// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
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

class SignupForm extends StatefulWidget {

const SignupForm({super.key,});

  @override
  State<SignupForm> createState() => _SignupFormState();
}
class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  String? _name;

  String? _email;

  String? _password;

    String? _ConfirmPass;

  String? _DateOfBirth;

  String? _MobileNo;



   void _submitFormOnRegister() async {
    final isValid = _formKey.currentState!.validate();

    // print("isValid = $isValid");
    if (isValid) {
      _formKey.currentState!.save();

      if (_password != _ConfirmPass) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Passwords do not match!'),
        backgroundColor: Colors.red,
      ),
    );
    return;
  }
      await signUpMethod();
                   
    }

  //   else {
  //   print("Form not valid ❌");
  // }
  }

  Future<void> signUpMethod() async {
    
    try {
  final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email:_email!,
    password: _password!,
  );

  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sign Up successful: ${credential.user?.email}'),
        backgroundColor: Colors.green,
      ),
    );

  Navigator.pushReplacement(
       context,
        MaterialPageRoute(builder: (context) =>Homescreen()));
} on FirebaseAuthException catch (e) {
  String message;
  if (e.code == 'weak-password') {
    message = 'The password provided is too weak.';
  } else if (e.code == 'email-already-in-use') {
    message = 'The account already exists for that email.';
  }
  else if (e.code == 'invalid-email') {
      message = 'Invalid email address.';
    }
    else if (e.code == 'operation-not-allowed') {
      message = 'Sign-up method not allowed.';
    } 
    else {
      message = 'Signup error: ${e.code}';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message,style: TextStyle(fontSize: 8),),
        backgroundColor: Colors.red,));
} catch (e) {
  print(e);
}
  }



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
           child: Form(
            key: _formKey, 
             child:Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextfieldWidget(
                  onchanged: (value) {
                  _name = value;
                },
                  txthint: 'Your full name',
                  txt: "Full Name",
                  // controller: _fullNameController,
                  emptyText: "Name is empty ,write your Name ",),
           
                TextfieldWidget(
                  onchanged: (value) {
                  _email = value;
                },
                  txthint: 'example@example.com',
                  txt: "Email",
                  // controller: _emailController,
                  emptyText: "E-mail is empty ,write your E-mail ",),
           
                TextfieldWidget(
                  onchanged: (value) {
                  _MobileNo = value;
                },
                  txthint: '+123 456 789',
                  txt: "Mobile Number",
                  isPhone: true,
                  // controller: _mobileController,
                  emptyText: "Mobile Number is empty ,write your Mobile Number",),
           
                TextfieldWidget(
                  onchanged: (value) {
                  _DateOfBirth = value;
                },
                  txthint: 'DD/MM/YYY',
                  txt: "Date Of Birth",
                  // controller: _dobController,
                  emptyText: "Date Of Birth is empty ,write your Date Of Birth",),
                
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
           
                TextfieldWidget(
                  onchanged: (value) {
                 _ConfirmPass = value;
                },
                  txthint: '.........',
                  txt: "Confirm Password",
                  isPassword: true,
                  // controller: _confirmPasswordController,
                  emptyText: "Password is empty ,confirm your Password ",
              ),

              SizedBox(height: 10,),

              Text("By continuing",
            style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.w500,
            fontSize: 10,),),

            SizedBox(height: 8,),

              ButtonWidget(
                backColor: AppColors.salmon, 
                txtColor: AppColors.terracotta,
                  txt: 'Sign Up',
                  onPressed: () {
                  // print("Signup button clicked");
                  
                  _submitFormOnRegister();
},
          ),
              ],
             ),   
               ),
         );
  }
}