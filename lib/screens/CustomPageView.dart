import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';

import '../widgets/CustomContainer.dart';

class CustomPageView extends StatelessWidget {
   CustomPageView({super.key,required this.pagecontroller});
  final PageController? pagecontroller;
  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pagecontroller,
      children: [
        CustomContainer(
          txt: 'Comfortable Space',
          desc: 'wwwwww ww www wwww wwwwwww wwww wwwwwwww www wwwwwwwww www wwwwwwww wwww wwwwwwww wwwww wwwwwww',
          img: 'lib/assets/Images/boarding1.png',),

        CustomContainer(
          txt: 'Modern Design',
          desc: 'wwwwww ww www wwww wwwwwww wwww wwwwwwww www wwwwwwwww www wwwwwwww wwww wwwwwwww wwwww wwwwwww',
          img: 'lib/assets/Images/boarding2.png',),

        CustomContainer(
          txt: 'Styled Living',
          desc: 'wwwwww ww www wwww wwwwwww wwww wwwwwwww www wwwwwwwww www wwwwwwww wwww wwwwwwww wwwww wwwwwww',
          img: 'lib/assets/Images/boarding3.png',),

        CustomContainer(
          txt: 'Relaxing Furniture',
          desc: 'wwwwww ww www wwww wwwwwww wwww wwwwwwww www wwwwwwwww www wwwwwwww wwww wwwwwwww wwwww wwwwwww',
          img: 'lib/assets/Images/boarding4.png',),

        

        
      ],
    );
  }
}

