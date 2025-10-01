import 'package:flutter/material.dart';
import 'package:flutter_after_sm/Consts/ColorConst.dart';
import '../Consts/ImageConst.dart';

class HeaderWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title; 
  final VoidCallback? onBack; 

  const HeaderWidget({
    super.key,
    required this.title,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppColors.white,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          color: AppColors.salmon,
          fontWeight: FontWeight.w500,
        ),),
      leading: IconButton(
        icon: Image.asset(AppImages.BackButton),
        onPressed: onBack ?? () => Navigator.pop(context),
      ),
    );
  }

  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
