import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
import 'package:flutter_after_sm/widgets/ButtonWidget.dart';
import 'package:flutter_after_sm/widgets/HeaderWidget.dart';
import 'package:flutter_after_sm/widgets/StarRatingWidget.dart';
import '../Models/ProductModel.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HeaderWidget(title: product.pname),
      
     
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Container(
        width: 400, 
        height: 300,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              bottom: 0,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: AppColors.beige,
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

        
            Positioned(
              top:20,
              bottom: 20,
              left:30,
              right: 30,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: AssetImage(product.pimage),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ],
        ),
           ),
            // SizedBox(height: 16),
            Spacer(flex: 1,),
            Text(product.pname,
              style: TextStyle(
              color: AppColors.orangeDark,
              fontSize: 16,
              fontWeight: FontWeight.bold),),

              Spacer(flex: 1,),

              Text(product.pdescription,
              style: TextStyle(
              color: AppColors.orangeDark,
              fontSize: 10,
              fontWeight: FontWeight.w400),),

              Spacer(flex: 1,),

              Divider(
                color: AppColors.salmon,   
                thickness: 1,         
                indent: 5,            
                endIndent: 5,        
            ), 
            Spacer(flex: 1,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(product.price,
                  style: TextStyle(
                  color: AppColors.salmon,
                  fontSize:20,
                  fontWeight: FontWeight.bold),),
                Text('\$',
                  style: TextStyle(
                  color: AppColors.salmon,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),),
      
      
                  Spacer(flex: 15,),
      
                Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      color: AppColors.salmon,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {},
                        child: Icon(
                          Icons.favorite,
                          size: 20,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
      
                  Spacer(flex:1 ,),
      
                  Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                      color: AppColors.salmon,
                      width: 1, ),
                      
                    
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {},
                        child: Icon(
                          Icons.add_outlined,
                          size: 25,
                          color: AppColors.salmon,
                        ),
                      ),
                    ),
                  ),
      
              ],
            ),

            Row(children: [

              Text("Users reviews",
              style: TextStyle(
              color: AppColors.orangeDark,
              fontSize: 10,
              fontWeight: FontWeight.w400),),

              Spacer(),

              StarRatingWidget(rating: 5)

            ],), 

            Spacer(flex: 3,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ButtonWidget(backColor: AppColors.salmon, txtColor: AppColors.terracotta, txt: "Add to Cart", onPressed: (){}),
              ],
            ),        
          Spacer(flex: 7,),
        
      
          ]
        ),
      ),
    
    );
  }
}
