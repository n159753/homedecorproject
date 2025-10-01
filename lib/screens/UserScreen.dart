import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';
import 'package:flutter_after_sm/screens/HomeScreen.dart';
import 'package:flutter_after_sm/screens/SecondScreen.dart';
import 'package:flutter_after_sm/widgets/HeaderWidget.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:google_fonts/google_fonts.dart';

import '../widgets/ButtonWidget.dart';
import '../widgets/HomeWidget.dart';
import '../widgets/navbar.dart';
import 'Auth/LoginScreen.dart';
import 'Auth/SignupScreen.dart';

class Userscreen extends StatefulWidget {

 

  const Userscreen({super.key});

  @override
  State<Userscreen> createState() => _UserscreenState();
}

class _UserscreenState extends State<Userscreen> {
   void _signOut() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Secondscreen()),
    );
  }

  @override
  Widget build(BuildContext context) {

     User? user = FirebaseAuth.instance.currentUser;

    String userName = user?.displayName ?? "No Name";
    String userId = user?.uid ?? "No ID";
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HeaderWidget(title: "My Profile"),
      body: 
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 15),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              // mainAxisSize: MainAxisSize.min,
                    
              children: [
              CircleAvatar(
                radius: 80,
              backgroundImage: AssetImage("lib/assets/Images/no_photo.webp"),
              ),
            
              Text(
                ' $userName',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                  fontWeight: FontWeight.bold
                ),
              ),
            
              Text(
                'ID: $userId',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 2 ,
                ),
              ),
            
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal:8, vertical: 10),
            
            
                  child: Container(
                    height: 85,
                    width:MediaQuery.of(context).size.height*0.7,
                    
                    decoration: BoxDecoration(
                      color: AppColors.salmon,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child:Center(
                  child: Padding(
                  padding: EdgeInsets.symmetric(horizontal:8, vertical: 5),
                  child: Row(
                    
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    
                    
                      children: [
                      
                      Column(
                        children: [
                           
                        IconButton(onPressed: (){},
                         icon: Icon(Icons.person_4_outlined,
                         color: AppColors.orangeDark,
                         size: 40,) ),
                        
                        Text(
                        'Profile',
                        textAlign: TextAlign.center,
                        style:GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,),),
                        ],
                        ),
                        VerticalDivider(
                            color: AppColors.beige,
                            thickness: 1,   
                            width: 20,     
                            indent: 20,     
                            endIndent:20, ),
                        Column(
                        children: [
                           
                        IconButton(onPressed: (){},
                         icon: Icon( Icons.receipt_long_outlined,
                         color: AppColors.orangeDark,
                         size: 40,) ),
            
                        Text(
                        'WishList',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                        fontSize: 8,
                         color: AppColors.orangeDark,
                         fontWeight: FontWeight.bold,
                        ),
                        ),
                        ],
                        ),
                          VerticalDivider(
                            color: AppColors.beige,
                            thickness: 1,   
                            width: 20,     
                            indent: 20,     
                            endIndent:20, ),
                        Column(
                        children: [
                          
                         IconButton(onPressed: (){},
                         icon: Icon( Icons.sell_outlined,
                         color: AppColors.orangeDark,
                         size: 40,) ),
            
                        Text(
                        'My Orders',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                        fontSize: 10,
                         color: AppColors.orangeDark,
                         fontWeight: FontWeight.bold,
                        ),
                        ),
                         
                        ],
                        
                        ),
                      ]
                  ),
                    ),
                  ),
                  ),
            ),),
            
            SizedBox(height: 25,),
                 Column(
                  spacing: 8,
                   children: [
                     ProfileButtons(txt: 'Privacy Policy', icon: Icons.key, onTap: () {  },),
            
                    ProfileButtons(txt: 'Payment Methods', icon: Icons.payment, onTap: () {  },),
            
                    ProfileButtons(txt: 'Notifications', icon: Icons.notifications, onTap: () {  },),
            
                    ProfileButtons(txt: 'Setting', icon: Icons.settings, onTap: () {  },),
            
                    ProfileButtons(txt: 'Help', icon: Icons.help_center, onTap: () {  },),
            
                    ProfileButtons(txt: 'Logout', icon: Icons.logout, onTap: () { _signOut(); },),
                   ],
                 ),
                 
            ],
            
                    
            
            ),
          ),
        ),
        ),


      bottomNavigationBar: NavbarWidget(
       currentIndex:4,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Homescreen()),
            );
          } else if (index == 1) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => const SearchScreen()),
            // );
          } else if (index == 2) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => const FavoriteScreen()),
            // );
          } else if (index == 3) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => const ProfileScreen()),
            // );
          }
          else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Userscreen()),
            );
          }
        },
      ),
    );
  }
}

class ProfileButtons extends StatelessWidget {
    final String txt;
  final IconData icon;
  final VoidCallback onTap;
  const ProfileButtons({
    super.key, required this.txt, required this.icon, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
     Container(
         height: 25,
         width: 25,
         decoration: BoxDecoration(
           color: AppColors.salmon,
           shape: BoxShape.circle,
         ),
         child: Center(
           child: GestureDetector(
             onTap: onTap,
             child: Icon(
               icon,
               size: 20,
               color: AppColors.white,
             ),
           ),
         ),
       ),
    
       SizedBox(width: 10,),
    
       Text(
           txt,
           textAlign: TextAlign.center,
           style: TextStyle(
           fontSize: 14,
            color: AppColors.orangeDark,
            fontWeight: FontWeight.w500,
           ),
           ),
    
      
    ],);
  }
}

