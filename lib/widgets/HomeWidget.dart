import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeWidget extends StatelessWidget {
  final String image;
  final Color color;
   
  const HomeWidget({
    super.key,
     required this.image, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    
    return Column(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.spaceBetween, 
    
      children: [
        Container(
          width: 155,
          height:150,
          child: Image.asset(
          image,
          fit: BoxFit.fill,
          ),
        ),
       
        Text(
           "HOME",
            style:
            GoogleFonts.poppins(
            fontSize: 35,
            fontWeight: FontWeight.w600,
            color: color ,
             letterSpacing: 1,
            height: 0.6,
            ),
          ),
    
          Text(
           "DECOR",
            style:
            GoogleFonts.poppins(
            fontSize: 25,
            fontWeight: FontWeight.w400,
            color: color ,
            letterSpacing: 10,
            ),
        
          ),
    
        
        
        ],
      );
  }
}