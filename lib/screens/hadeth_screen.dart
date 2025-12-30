
import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/widgets/hadethDM.dart';

import '../utilities/image_paths.dart';
import '../utilities/text_styel.dart';
import '../widgets/hadethTab.dart';

class HadethScreen extends StatefulWidget {
  const HadethScreen({super.key});

  @override
  State<HadethScreen> createState() => _HadethScreenState();
}

class _HadethScreenState extends State<HadethScreen> {

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadith();
  }
  @override
  Widget build(BuildContext context) {
    return  Container(
        padding: EdgeInsets.only(top: 30, left: 8, right: 8),
    decoration: BoxDecoration(
    image: DecorationImage(
    fit: BoxFit.fill,
    image: AssetImage(ImagePath.tajMahal),
    ),
    ),child: Scaffold(backgroundColor: AppColors.black.withAlpha(140)
        ,

      body:Container(width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
          crossAxisAlignment:CrossAxisAlignment.center,
              children: [Stack(
            children: [
              Image.asset(width: 299, height: 141, ImagePath.mosque01),
              Positioned(
                bottom: 0,
                left: 80,
                child: Text("Islamy", style: AppStyles.BoldGold60),
              ),
            ],
          ),
                Container(child:CarouselSlider.builder(
                  itemCount: hadithList.length,
                  itemBuilder: (context, index, realIndex) {
                    return HadethTab(titl:hadithList[index].titl
                        ,content: hadithList[index].hadethContent,
                        index:hadithList[index].index);


                  },
                  options: CarouselOptions(
                    height:600,
                    autoPlay: false,
                    enlargeCenterPage: true,

                  ),

                )
                )
          ],),
        ),
      )
    ),
    );
  }
  List<HadethDM> hadithList = [];


 Future <void> loadHadith  () async {
for(int i=1;i<51;i++){

String hadethText=  await rootBundle.loadString('assets/files/hadeth/h$i.txt');
hadethText=hadethText.trim();
List <String> hadethLiens =hadethText.split("\n");
String title = hadethLiens[0];
hadethLiens.removeAt(0);
String content= hadethLiens.join();


print (title);
print (content);
print("------------------------------");

hadithList.add(HadethDM(title,content,i));
}

setState(() {

});
  }
}
