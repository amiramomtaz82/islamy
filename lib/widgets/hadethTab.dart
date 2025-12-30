import 'package:flutter/material.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/text_styel.dart';

import '../utilities/image_paths.dart';

class HadethTab extends StatelessWidget {
  final String titl;
  final String content;



 final int index;
   const HadethTab({super.key,
     required this.titl,
     required this.content,
     required this.index});

  @override
  Widget build(BuildContext context) {
    return  Container(decoration:BoxDecoration
      (color: AppColors.gold,image:DecorationImage
      (image:AssetImage(ImagePath.hadithCardBackground),fit: BoxFit.cover,
    colorFilter: ColorFilter.mode(
    AppColors.gold.withOpacity(0.6),
    BlendMode.srcATop)
    )
    ,borderRadius: BorderRadius.circular(20)),
      child:
          Stack(children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children: [Image.asset(ImagePath.img_left_corner,color: AppColors.black,),
            Image.asset(ImagePath.img_right_corner,color: AppColors.black,)],
                ),
          ),
          Align(alignment: Alignment.topCenter,child:
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Hadith $index",style: AppStyles.Boldblack16,),
          ),)
,
          Padding(
            padding: const EdgeInsets.all( 20),
            child: SingleChildScrollView(
              child: Column(
                children: [SizedBox(height: 20,),
                  Text(titl,style: AppStyles.Boldblack20,),
                  SizedBox(height: 20,),
                  Text(content,style: AppStyles.Boldblack16,),
                ],
              ),
            ),
          ),Align(alignment: Alignment.bottomCenter,child:Image.asset(ImagePath.mosque02,color: AppColors.black))




              ]),





    );

  }
}
