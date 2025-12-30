import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppStyles {
  static const TextStyle BoldGold16 =TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: AppColors.gold,fontFamily: "janna");
  static const TextStyle BoldGold20 =TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: AppColors.gold,fontFamily: "janna");
  static const TextStyle BoldGold24=TextStyle(fontSize: 24,fontWeight: FontWeight.w700,color: AppColors.gold,fontFamily: "janna");

  static const TextStyle Boldblack24=TextStyle(fontSize: 24,fontWeight: FontWeight.w700,color: AppColors.black,fontFamily: "janna");
  static const TextStyle Boldwhite14=TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.white,fontFamily: "janna");

  static const TextStyle BoldGold60=TextStyle(fontSize:60,fontWeight: FontWeight.w700,color: AppColors.gold,fontFamily: "kamali");
  static const TextStyle Boldblack16=TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: AppColors.black,fontFamily: "janna");
  static const TextStyle Boldblack20=TextStyle(fontSize: 20,fontWeight: FontWeight.w700,color: AppColors.black,fontFamily: "janna");

  }