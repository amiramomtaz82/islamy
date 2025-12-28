import 'package:flutter/material.dart';
import 'package:islamy/utilities/colors.dart';

class ItemNavigationBottom {
  static BottomNavigationBarItem build({
    required String image,
    required String title,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: Container(padding:EdgeInsets.symmetric(vertical: 4, horizontal: 18),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black.withAlpha(140) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),

        child: ImageIcon(
          AssetImage(image,),
          color: isSelected?AppColors.white:AppColors.black,
        ),
      ),
      label: title
    );
  }
}
