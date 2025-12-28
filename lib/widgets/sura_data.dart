import 'package:flutter/material.dart';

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
  const MostRecent({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      width: 410,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder:
            (context, index) => Container(margin:EdgeInsets.only(right: 16),
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(color: AppColors.gold),
          child: Row(
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(suraDetails[index].titleAr),
                  Text(suraDetails[index].tileEn),
                  Text("${suraDetails[index].suraVerses} Verses"),
                ],
              ),SizedBox(width: 30,),

              Image.asset(ImagePath.quranSura),
            ],
          ),
        ),
      ),
    );
  }
}
