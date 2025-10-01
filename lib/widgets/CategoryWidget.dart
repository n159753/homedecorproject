import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Models/CategoryModel.dart';

import '../Consts/ColorConst.dart';

class CategoryWidget extends StatefulWidget {
  final CategoryModel category;
  final bool isSelected; 


   CategoryWidget({
    super.key, required this.category,
     required this.isSelected,


    
  });

  @override
  State<CategoryWidget> createState() => _CategoryWidgetState();
}

class _CategoryWidgetState extends State<CategoryWidget> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Container(
       height: 50,
      width: 60,
      decoration: BoxDecoration(
      color: AppColors.beige,
      shape: BoxShape.rectangle,
      borderRadius: BorderRadius.circular(12),
       ),
      child: IconButton(
      onPressed: 
      (){
        widget.category.onPressed(context); 
        setState(() {
              isSelected = !isSelected;
            }); 
      },
      
      
       icon: Icon(
        widget.category.categoryicon,
        size: 40,
        color: AppColors.brownRosy,)),
      ),
    );
  }
}