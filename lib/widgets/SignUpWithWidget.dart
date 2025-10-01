import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_after_sm/screens/HomeScreen.dart';

import '../Consts/ColorConst.dart';
import '../Consts/ImageConst.dart';

class SignUpWithWidget extends StatelessWidget {
  const SignUpWithWidget({
    super.key,required this.asktxt,required this.btntxt, required this.onPressed
  });
final String asktxt;
final String btntxt;
final VoidCallback onPressed;

Future<UserCredential> signInWithGoogle() async {
  
  // Create a new provider
  GoogleAuthProvider googleProvider = GoogleAuthProvider();

  googleProvider.addScope('https://www.googleapis.com/auth/contacts.readonly');
  googleProvider.setCustomParameters({
    'login_hint': 'user@example.com'
  });

  // Once signed in, return the UserCredential
  return await FirebaseAuth.instance.signInWithPopup(googleProvider);

  // Or use signInWithRedirect
  // return await FirebaseAuth.instance.signInWithRedirect(googleProvider);
}
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("or sign up with",
              style: TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
              fontSize: 10,),),
          ],
        ),
    
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
              IconButton(
              onPressed: (){},
              icon: Image.asset(AppImages.facebook_icon)),

              IconButton(
              onPressed: () async  {
              try {
                await signInWithGoogle(); 
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Homescreen()), 
                );
              } catch (e) {
                print("Error in Google Sign-In: $e");
              }
            },
              icon: Image.asset(AppImages.google_icon)),
          ],    
        ),
              
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
                asktxt,
                style: TextStyle(fontSize: 10,color: const Color.fromARGB(192, 0, 0, 0),),
                ),
              
                  TextButton(
              onPressed: onPressed,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero, 
                minimumSize: Size(0, 0), 
                
              ),
              child: Text(
                btntxt,
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.salmon,
                  fontWeight: FontWeight.bold,
                  
                ),
              ),),
          ],
        ),
      ],
    );
  }
}