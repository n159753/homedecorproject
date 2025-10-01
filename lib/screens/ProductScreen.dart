import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
import 'package:flutter_after_sm/Models/ProductModel.dart';
import 'package:flutter_after_sm/widgets/ProductWidget.dart';

import '../Lists/ProductList.dart';
import '../widgets/HeaderWidget.dart';

class ProductScreen extends StatefulWidget {
  final String category;
  const ProductScreen({super.key, required this.category});

  @override
  State<ProductScreen> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductScreen> {
  late String selectedCategory;


  
  @override
  void initState() {
    super.initState();
    selectedCategory = widget.category;
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products
        .where((product) => product.pcategory == selectedCategory)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HeaderWidget(title: selectedCategory),
        
      
      
      body: filteredProducts.isEmpty
          ? Center(child: Text("No Products for this Category"))
          : GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, 
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.75, 
          ),
          itemCount: filteredProducts.length,
          itemBuilder: (context, index) {
            return ProductWidget(product: filteredProducts[index]);
          },
        ),
     
    );
  }
}
