import 'package:flutter/material.dart';
import 'package:islamy/widgets/saveAndLoad.dart';

import '../utilities/colors.dart';
import '../utilities/image_paths.dart';
import 'Lists.dart';

class SuraData {
  final String tileEn;
  final String titleAr;
  final String suraVerses;
  final String suraNo;
  final String? image;

  SuraData({
    required this.tileEn,
    required this.titleAr,
    required this.suraVerses,
    required this.suraNo,
     this.image
  }) ;


}
class MostRecent extends StatelessWidget {
  final SuraData suraData;
  const MostRecent({super.key,required this.suraData});

  @override
  Widget build(BuildContext context) {
    return Container(margin:EdgeInsets.only(right: 16),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(color: AppColors.gold),
      child: Row(
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(suraData.tileEn),
              Text(suraData.titleAr),
              Text("${suraData.suraVerses} Verses"),
            ],
          ),SizedBox(width: 30,),

          Image.asset(ImagePath.quranSura),
        ],
      ),
    );
  }

}




