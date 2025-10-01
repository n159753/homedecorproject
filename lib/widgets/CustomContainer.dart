import 'package:flutter/material.dart';

import '../Consts/ColorConst.dart';

class CustomContainer extends StatelessWidget {
  final String txt;
  final String desc;
  final String img;
  const CustomContainer({
    super.key, required this.txt,
    required this.desc,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height:MediaQuery.of(context).size.height*0.6,
      width:double.infinity ,
      color: AppColors.white,
      child: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height*0.6,
            width: double.infinity,
            color: AppColors.white,
            child: Image.asset(img,fit: BoxFit.fill,),
          ),
      
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 20),
            child: Column(
              spacing: 10,

              children: [
                Text(txt,
                style: TextStyle(
                  color: AppColors.salmon,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),),

                
            
                 Text(desc,
              softWrap: true,
              textAlign: TextAlign.center,
              style: TextStyle(
              color: AppColors.orangeDark,
              fontSize:9,
              fontWeight: FontWeight.w500,
            ),),
              ],
            ),
          ),
      
         
      
      
        ],
      ),
    );
  }
}