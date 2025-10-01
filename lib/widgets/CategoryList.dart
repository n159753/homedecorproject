import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Models/CategoryModel.dart';
import 'package:flutter_after_sm/widgets/CategoryWidget.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import '../screens/Auth/LoginScreen.dart';
import '../screens/ProductScreen.dart';


class CategoryList extends StatelessWidget {
  final String selectedCategory;
   CategoryList({
    super.key, required this.selectedCategory, 

    
  });

List<CategoryModel> categories = [
  CategoryModel(
    catname: "Living Room",
    categoryicon: Icons.chair_outlined,
    onPressed: (context) {
     Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => ProductScreen(category:"Living Room" ,)));
},
  ),
  CategoryModel(
    catname: "Bed Room",
    categoryicon: Icons.bed_outlined,
    onPressed: (context) {
     Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => ProductScreen(category:"Bed Room" ,)));
    },
  ),
  CategoryModel(
    catname: "Dining Room",
    categoryicon: MdiIcons.table,
    onPressed: (context) {
      Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => ProductScreen(category:"Dining Room" ,)));
      
    },
  ),
  CategoryModel(
    catname: "Kitchen",
    categoryicon: Icons.kitchen,
    onPressed: (context) {
     Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => ProductScreen(category:"Kitchen" ,)));
    },
  ),
  CategoryModel(
    catname: "Office",
    categoryicon: MdiIcons.chairRolling,
    onPressed: (context) {
      Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => ProductScreen(category:"Office" ,)));
    },
  ),
];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: categories.length,      
    itemBuilder: (context, index) {
      final category = categories[index];   
      return CategoryWidget(category: category, isSelected: category.catname == selectedCategory,);
    
    }
    );
  }
}