import 'package:flutter/material.dart';
import 'package:islamy/utilities/image_paths.dart';

import '../utilities/colors.dart';
import '../utilities/text_styel.dart';

class OnBoardingPage extends StatelessWidget {
  final String lineOne;
  final String lineTwo;
  final String image;
  final bool isSelected;

  const OnBoardingPage({
    super.key,
    required this.lineOne,
    required this.lineTwo,
    required this.image,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(children: [



        const SizedBox(height: 10),

        Image.asset(image,width: 398,height: 415,),
        const SizedBox(height: 5,),
         Text(lineOne,style:AppStyles.BoldGold16),
        const SizedBox(height: 20,),
         Text(lineTwo,style:AppStyles.BoldGold16,),
        const SizedBox(height: 5,),



      ],),
    );
  }
}

List<OnBoardingPage> onBoardingList = [
  OnBoardingPage(
    lineOne: "",
    lineTwo: "Welcome To Islamic App",
    image: ImagePath.welcom,
    isSelected: true,
  ),
  OnBoardingPage(
    lineOne: "Welcome To Islami",
    lineTwo: "We Are Excited To Have You In our Comunity",
    image: ImagePath.kabba,
    isSelected: false,
  ),
  OnBoardingPage(
    lineOne: "Reading The Quran",
    lineTwo: "Read and you Lord is the Most Generous",
    image: ImagePath.reading,
    isSelected: false,
  ),

  OnBoardingPage(
    lineOne: "Bearish",
    lineTwo: "Praise the name of your Lord, the Most high",
    image: ImagePath.bearish,
    isSelected: false,
  ),
  OnBoardingPage(
    lineOne: "Holy Quran Radio",
    lineTwo:
        "You can Listen to the Holy Quran Radio through the App for free an easily ",
    image: ImagePath.radio,
    isSelected: false,
  ),
];
