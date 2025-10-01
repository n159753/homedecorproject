import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  final Color backColor;
  final Color txtColor;
  final String txt;
  final VoidCallback onPressed;
  final Size? size;

  
  const ButtonWidget({
    super.key,
    required this.backColor, 
    required this.txtColor, 
    required this.txt,
    required this.onPressed,
     this.size,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton
     (
       onPressed:onPressed,
       style: ElevatedButton.styleFrom(
       backgroundColor: backColor,
       minimumSize: size ?? const Size(180, 45),),
       child:  
       Text(txt,
       style: TextStyle(
         fontSize: 15,
         color: txtColor),),
     );
  }
}