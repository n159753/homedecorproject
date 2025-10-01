import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
import 'package:flutter_after_sm/Consts/ImageConst.dart';
import 'package:flutter_after_sm/screens/UserScreen.dart';
import 'package:flutter_after_sm/widgets/CategoryList.dart';
import 'package:flutter_after_sm/widgets/HeaderWidget.dart';
import 'package:flutter_after_sm/widgets/NewCollectionWidgettList.dart';

import '../widgets/CategoryWidget.dart';
import '../widgets/ProductWidget.dart';
import '../widgets/navbar.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}


class _HomescreenState extends State<Homescreen> {
  String selectedCategory = "Living Room";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor:AppColors.white, 
          title: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 3),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hi, Welcome Back",
                    style: TextStyle(
                      color: AppColors.salmon,
                      fontSize: 14,
                      fontWeight: FontWeight.w600),),

                    Text("Create spaces that bring joy",
                      style: TextStyle(
                        color: AppColors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.w200),),
                        
                  ],
                ),
            
                Spacer(),

                Container(
                  height: 35,
                  width: 35,                 
                  decoration: BoxDecoration(
                  color: AppColors.salmon,
                  shape: BoxShape.circle, ),
                  child: IconButton(
                    onPressed: (){},
                     icon: Icon(
                      Icons.search,
                      size: 20,
                      color: AppColors.orangeDark,)),
                ),
              ],
            ),
          ),
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    itemBuilder: (context,index){
                      return Padding(
                        padding: const EdgeInsets.only(right: 15),
                        child: Container(
                          width: 250,
                          height: 100,
                          child: Image.asset(AppImages.offer),
                        ),
                      );
                    }
                    ),
                ),
          
                Column(
                  spacing: 15,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  
                  children: [
                    Text("Categories",
                      style: TextStyle(
                        color: AppColors.terracotta,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),),
          
                  SizedBox(
                  height: 55,
                  child: CategoryList(selectedCategory: selectedCategory,)
                    
                ),
                  ],
                ),
          
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  
                  children: [
                    Text("Best Seller",
                      style: TextStyle(
                        color: AppColors.terracotta,
                        fontSize: 12,
                        fontWeight: FontWeight.bold),),
          
                  Container(
                        width: 300,
                        height:150,
                        child: Image.asset(AppImages.seller,fit: BoxFit.contain,),
                      ),
                  ],
                ), 
          
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                     Text("New collection",
                        style: TextStyle(
                          color: AppColors.terracotta,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),),
                          
                    Newcollectionlist(),
                  ],
                ),
              ),            
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: NavbarWidget(
       currentIndex: 0,
        onTap: (index) {
          if (index == 0) {
          } else if (index == 1) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => const SearchScreen()),
            // );
          } else if (index == 2) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => const FavoriteScreen()),
            // );
          } else if (index == 3) {
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(builder: (_) => const ProfileScreen()),
            // );
          }
          else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Userscreen()),
            );
          }
        },
      ),

    );
  }
}



