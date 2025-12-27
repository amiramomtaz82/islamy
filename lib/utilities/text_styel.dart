import 'package:flutter/material.dart';

import 'colors.dart';

abstract final class AppStyles {
  static const TextStyle BoldGold16 =TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: AppColors.gold,fontFamily: "assets/font/Janna_LT_Bold.ttf");
  static const TextStyle BoldGold24=TextStyle(fontSize: 24,fontWeight: FontWeight.w700,color: AppColors.gold,fontFamily: "assets/font/Janna_LT_Bold.ttf");

  static const TextStyle Boldblack24=TextStyle(fontSize: 24,fontWeight: FontWeight.w700,color: AppColors.black,fontFamily: "assets/font/Janna_LT_Bold.ttf");
  static const TextStyle Boldwhite14=TextStyle(fontSize: 14,fontWeight: FontWeight.w700,color: AppColors.white,fontFamily: "assets/font/Janna_LT_Bold.ttf");
  }