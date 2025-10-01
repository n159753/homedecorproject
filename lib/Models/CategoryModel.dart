import 'package:flutter/material.dart';

class CategoryModel {
  final IconData categoryicon;
   final Function(BuildContext) onPressed;
   final String catname;

  CategoryModel( { 
    required this.categoryicon,
    required this.onPressed,
    required this.catname});

}