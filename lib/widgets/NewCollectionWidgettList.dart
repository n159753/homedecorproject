import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';
import 'package:flutter_after_sm/Consts/ProductImgConst.dart';
import 'package:flutter_after_sm/widgets/CategoryWidget.dart';
import 'package:flutter_after_sm/widgets/ProductWidget.dart';
import '../Models/ProductModel.dart';

class Newcollectionlist extends StatelessWidget {
  
  Newcollectionlist({
    super.key,

    
  });

  List<ProductModel> newcollection = [
  ProductModel(
  pname: "Aluminum Chair",
  pdescription:"wwww ww www wwwwww www=",
  price:"120.0",
  pimage:ProductImages.AluminumChair,
  pcategory:"", 
  ),

  ProductModel(
  pname: "Stylish Chair",
  pdescription:"wwww ww www wwwwww www=",
  price:"120.0",
  pimage:ProductImages.StylishChair,
  pcategory:"", 
  ),
  
];



  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      width: double.infinity,
      child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: newcollection.length,      
      itemBuilder: (context, index) {
      final product = newcollection[index];   
      return ProductWidget(product: product);
      
      }
      ),
    );
  }
}