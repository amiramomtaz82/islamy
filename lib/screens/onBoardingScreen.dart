import 'package:flutter/material.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/image_paths.dart';
import 'package:islamy/utilities/text_styel.dart';
import 'package:islamy/widgets/onBoardingPage.dart';

class OnBoardingScreen extends StatefulWidget {
  static String routeName = "bordingScreen";

  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController controller =PageController();
  int currentIndex= 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.black,

        body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [Image.asset(ImagePath.islayLogo,width: 291,height: 171,),
                SizedBox(height: 600,
                  child: PageView.builder(
                      controller: controller,
                      onPageChanged: (index){currentIndex=index;
                      setState(() {

                      });},
                      itemCount: onBoardingList.length,
                      itemBuilder: (context, i) =>
                          OnBoardingPage(lineOne: onBoardingList[i].lineOne,
                              lineTwo: onBoardingList[i].lineTwo,
                              image: onBoardingList[i].image,
                              isSelected: onBoardingList[i].isSelected)


                  ),
                ),
                Row(
                  children: [
                  IconButton( onPressed: () {if (currentIndex > 0) {
        controller.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,

        );setState(() {

        });
        }}, icon: const Text("Back",style:AppStyles.BoldGold16)),
                  const Spacer(flex: 2,),

                  Padding(
                    padding: const EdgeInsets.all(2.0),
                    child:(currentIndex != 0)? Icon(Icons.circle,size:10,color: AppColors.gold,):
                    Container(width: 20,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(50),
                      ),),
                  ), Padding(
                      padding: const EdgeInsets.all(2.0),
                      child:(currentIndex != 1)? Icon(Icons.circle,size:10,color: AppColors.gold,):
                      Container(width: 20,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(50),
                        ),),
                    ), Padding(
                      padding: const EdgeInsets.all(2.0),
                      child:(currentIndex != 2)? Icon(Icons.circle,size:10,color: AppColors.gold,):
                      Container(width: 20,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(50),
                        ),),
                    ), Padding(
                      padding: const EdgeInsets.all(2.0),
                      child:(currentIndex != 3)? Icon(Icons.circle,size:10,color: AppColors.gold,):
                      Container(width: 20,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(50),
                        ),),
                    ), Padding(
                      padding: const EdgeInsets.all(2.0),
                      child:(currentIndex != 4)? Icon(Icons.circle,size:10,color: AppColors.gold,):
                      Container(width: 20,
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(50),
                        ),),
                    ),

                  const Spacer(flex: 2,),
                  IconButton(onPressed: () {

                    if (currentIndex < onBoardingList.length - 1) {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                      setState(() {

                      });
                    }
                  }, icon: const Text("Next",style:AppStyles.BoldGold16 ,)),

                ],)
              ],
            )
        )
    );
  }
}