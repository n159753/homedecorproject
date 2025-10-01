import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import '../Consts/ColorConst.dart';

class CustomIndicator extends StatelessWidget {
  final double? dotindex;
  const CustomIndicator({
    super.key,required this.dotindex,
  });

  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      dotsCount: 4,
      position: dotindex!,
    decorator: DotsDecorator(
      color: AppColors.beige, 
      activeColor: AppColors.salmon,
      size: const Size.square(9.0),
      activeSize: const Size(25.0, 9.0),
      activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
    ),
           );
  }
}