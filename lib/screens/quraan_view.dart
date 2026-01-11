

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/image_paths.dart';
import 'package:islamy/utilities/text_styel.dart';
import 'package:islamy/widgets/most_recent.dart';

import '../widgets/Lists.dart';

class QuraanView extends StatefulWidget {
 static String rootName="quraanView";
  const QuraanView({super.key});

  @override
  State<QuraanView> createState() => _QuraanViewState();
}

class _QuraanViewState extends State<QuraanView> {

 String suraContent =" ";
 late SuraData suraData;
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // this function be called once after the build function
    // as i need the build function to get surData info
    WidgetsBinding.instance.addPostFrameCallback((_){
      readFile();
    });
  }
  @override
  Widget build(BuildContext context) {

   suraData =ModalRoute.of(context)!.settings.arguments as SuraData;
    return  Scaffold(backgroundColor:AppColors.black,
    appBar: AppBar(title: Text(suraData.tileEn,style: AppStyles.BoldGold20,),centerTitle: true,),
     body: Padding(
       padding: const EdgeInsets.all(8.0),
       child: Column(
         children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Image.asset(ImagePath.img_left_corner),
           Text(suraData.titleAr,style: AppStyles.BoldGold24,),
           Image.asset(ImagePath.img_right_corner)

         ],

         ),
           Expanded(
             child: SizedBox(child:SingleChildScrollView(
               child: Text(suraContent,style: AppStyles.BoldGold20,textDirection:TextDirection.rtl,
                 textAlign: TextAlign.center,
               
               ),
             )),
           ),


           Image.asset(ImagePath.mosque02)
         ],
       ),
     ),



     );




  }
  readFile()async{
    var fileName= "assets/files/quran/${suraData.suraNo}.txt";

    suraContent= await rootBundle.loadString(fileName);
   suraContent= suraContent.trim();
    List <String> suraLiens=suraContent.split("\n");
    for (int i=0 ;i <suraLiens.length;i++){
     suraLiens[i] += "{${i + 1}}";


    }
    suraContent=suraLiens.join();



setState(() {

});

  }
}
