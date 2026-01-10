import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:islamy/screens/quraan_view.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/image_paths.dart';
import 'package:islamy/utilities/text_styel.dart';
import 'package:islamy/widgets/Lists.dart';

import '../widgets/saveAndLoad.dart';
import '../widgets/most_recent.dart';
import '../widgets/textField.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    loadSuraFromPerefrences();
    setState(() {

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
                child:
                TextfieldQuraan(onSearch:  (query) {
    if (query
        .trim()
        .isEmpty) {
    filteredSuraList = suraDetails;
    }

    else {
    filteredSuraList = suraDetails.where((e) {
    return  e.tileEn.toLowerCase().contains(query.toLowerCase())||
    e.titleAr.contains(query);
    }).toList();
    }setState(() {

    });
    })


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
              if (mostRecentSuraList.isNotEmpty)SizedBox(
      height: 140,
      width: 410,
          child: ListView.builder(
          scrollDirection: Axis.horizontal,
      itemCount: mostRecentSuraList.length,
      itemBuilder:
          (context, index) => MostRecent(suraData:mostRecentSuraList[index])
    ),
    ),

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
                  itemCount: filteredSuraList.length,

                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () async{

                        saveSuraToSharedPreferences(filteredSuraList[index]);
                        await Navigator.pushNamed(
                          context,
                          QuraanView.rootName,
                          arguments: filteredSuraList[index],
                        );
                        // this block of code will be executed when user return back to this screen
                        loadSuraFromPerefrences();
                        setState(() {

                        });
                      },
                      child: Card(
                        color: AppColors.black,
                        child: ListTile(
                          leading: Stack(
                            children: [
                              Image.asset(ImagePath.img_sur_number_frame),
                              Positioned(
                                top: 17,
                                left: 22,
                                child: Text(
                                  filteredSuraList[index].suraNo,
                                  style: AppStyles.Boldwhite14,
                                ),
                              ),
                            ],
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                filteredSuraList[index].tileEn,
                                style: AppStyles.Boldwhite14.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                "${filteredSuraList[index].suraVerses} Verses",
                                style: AppStyles.Boldwhite14.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                          trailing: Text(
                            filteredSuraList[index].titleAr,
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
