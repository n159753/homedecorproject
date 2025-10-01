import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';

class StarRatingWidget extends StatelessWidget {
  final int rating; 
  final int maxRating;
  final double size;
  final Color filledColor;
  final Color unfilledColor;

  const StarRatingWidget({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.size = 15,
    this.filledColor = AppColors.salmon,
    this.unfilledColor = AppColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxRating, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: index < rating ? filledColor : unfilledColor,
          size: size,
        );
      }),
    );
  }
}
