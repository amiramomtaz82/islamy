import 'package:flutter/material.dart';

import '../utilities/colors.dart';
import '../utilities/image_paths.dart';
import '../utilities/text_styel.dart';

class TextfieldQuraan extends StatelessWidget {
  const TextfieldQuraan({super.key});

  @override
  Widget build(BuildContext context) {
    return  TextField( cursorColor: AppColors.gold,
      textAlign: TextAlign.left,
      decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius:BorderRadius.circular(20) ,
              borderSide:BorderSide(color: AppColors.gold)),
          enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.gold),
              borderRadius:BorderRadius.circular(20)


          ),

          focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.gold),
              borderRadius:BorderRadius.circular(20)),

          hintText: "Surah Name",
          hintStyle: AppStyles.Boldwhite14,
          contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),

          prefixIcon: Image(color: AppColors.gold,image:AssetImage(ImagePath.mus7af),)

      )
      ,);
  }
}
