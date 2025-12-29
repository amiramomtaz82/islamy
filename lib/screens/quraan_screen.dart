import 'package:flutter/material.dart';
import 'package:islamy/screens/quraan_view.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/image_paths.dart';
import 'package:islamy/utilities/text_styel.dart';
import 'package:islamy/widgets/Lists.dart';

import '../widgets/sura_data.dart';
import '../widgets/textField.dart';

class QuraanScreen extends StatefulWidget {
  const QuraanScreen({super.key});

  @override
  State<QuraanScreen> createState() => _QuraanScreenState();
}

class _QuraanScreenState extends State<QuraanScreen> {
  void initState() {
    // TODO: implement initState
    super.initState();
    suraDetails = List.generate(nameAr.length, (index) {
      return SuraData(
        suraVerses: versesNo[index],
        titleAr: nameAr[index],
        tileEn: nameEng[index],
        suraNo: "${index + 1}",
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 30, left: 8, right: 8),
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(ImagePath.tajMahal),
        ),
      ),

      child: Scaffold(
        backgroundColor: AppColors.black.withAlpha(100),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              Stack(
                children: [
                  Image.asset(width: 299, height: 141, ImagePath.mosque01),
                  Positioned(
                    bottom: 0,
                    left: 80,
                    child: Text("Islamy", style: AppStyles.BoldGold60),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextfieldQuraan(),
              ),

              SizedBox(height: 10),

              Container(
                padding: EdgeInsets.all(8),
                width: double.infinity,
                child: Text(
                  textAlign: TextAlign.left,
                  "Most Recently",
                  style: AppStyles.Boldwhite14.copyWith(fontSize: 16),
                ),
              ),
              MostRecent(),
              Container(
                padding: EdgeInsets.all(8),
                width: double.infinity,
                child: Text(
                  textAlign: TextAlign.left,
                  "Sura List",
                  style: AppStyles.Boldwhite14.copyWith(fontSize: 16),
                ),
              ),
              SizedBox(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.all(0),
                  itemCount: suraDetails.length,

                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, QuraanView.rootName,
                          arguments:suraDetails[index]
                        );
                      },
                      child: Card(
                        color: AppColors.gold,
                        child: ListTile(
                          leading: Stack(
                            children: [
                              Image.asset(ImagePath.img_sur_number_frame),
                              Positioned(
                                top: 17,
                                left: 22,
                                child: Text(
                                  suraDetails[index].suraNo,
                                  style: AppStyles.Boldwhite14,
                                ),
                              ),
                            ],
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                suraDetails[index].tileEn,
                                style: AppStyles.Boldwhite14.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                "${suraDetails[index].suraVerses} Verses",
                                style: AppStyles.Boldwhite14.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                          trailing: Text(
                            suraDetails[index].titleAr,
                            style: AppStyles.Boldwhite14.copyWith(fontSize: 18),
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Divider(
                      thickness: 1,
                      height: 0,
                      indent: 20,
                      // space from the left
                      endIndent: 20,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
