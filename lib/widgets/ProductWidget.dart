import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Models/ProductModel.dart';

import '../Consts/ColorConst.dart';
import '../screens/ProductDetailScreen.dart';

class ProductWidget extends StatelessWidget {
  final ProductModel product;
  const ProductWidget({
    super.key,required this.product
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  },
      child: Container(
        width: 150,
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 100,
                width: 150,
                // decoration: BoxDecoration(
                // borderRadius: BorderRadius.circular(16),),
                // clipBehavior: Clip.antiAlias,
                child: Image.asset(product.pimage,fit: BoxFit.cover,)),
              
              Text(product.pname,
              style: TextStyle(
              color: AppColors.orangeDark,
              fontSize: 12,
              fontWeight: FontWeight.bold),),
          
              Text(product.pdescription,
              maxLines: 2,
              overflow: TextOverflow.ellipsis, 
              style: TextStyle(
              color: AppColors.orangeDark,
              fontSize: 8,
              fontWeight: FontWeight.w500),),
          
              Divider(
                color: AppColors.salmon,   
                thickness: 1,         
                indent: 5,            
                endIndent: 5,        
            ), 
      
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(product.price,
                  style: TextStyle(
                  color: AppColors.terracotta,
                  fontSize:15,
                  fontWeight: FontWeight.bold),),
                Text('\$',
                  style: TextStyle(
                  color: AppColors.terracotta,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),),
      
      
                  Spacer(flex: 7,),
      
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
                      color: AppColors.salmon,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {},
                        child: Icon(
                          Icons.add,
                          size: 25,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
      
              ],
            ),         
            ],
          ),
        ),
      ),
    );
  }
}