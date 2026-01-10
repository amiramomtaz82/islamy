import 'package:flutter/material.dart';
import 'package:islamy/screens/quraan_screen.dart';
import 'package:islamy/widgets/Lists.dart';
import 'package:islamy/widgets/most_recent.dart';
import 'package:islamy/screens/radio_screen.dart';
import 'package:islamy/screens/sebha_screen.dart';
import 'package:islamy/screens/time_screen.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/image_paths.dart';
import 'package:islamy/utilities/text_styel.dart';
import 'package:islamy/widgets/item_navigation_bottom.dart';

import 'hadeth_screen.dart';

class Home extends StatefulWidget {

  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;
  String routeName= "home";
  List <Widget> screens=[ QuraanScreen(),
  HadethScreen(),SebhaScreen(),RadioScreen(),TimeScreen()];
@override





  @override
  Widget build(BuildContext context) {
    return Theme(data:ThemeData(canvasColor: AppColors.gold),
      child: Scaffold(
        body:screens[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          selectedFontSize: 16,
          selectedItemColor: Colors.white,



          //selectedItemColor: AppColors.white,
          unselectedItemColor: AppColors.black,
          onTap: (index) {
            selectedIndex = index;
            setState(() {

            });
          },
          items:
          [ ItemNavigationBottom.build(image: ImagePath.mus7af,
              title: "quran",isSelected: selectedIndex==0),
            ItemNavigationBottom.build(image: ImagePath.hadithIc,
                title: "Hadith",isSelected:selectedIndex==1),
            ItemNavigationBottom.build(image: ImagePath.seb7a,
                title: "Sebha",isSelected: selectedIndex==2),
            ItemNavigationBottom.build(image: ImagePath.radio,
                title: "Radio",isSelected: selectedIndex==3),
            ItemNavigationBottom.build(image: ImagePath.time,
                title: "Time",isSelected: selectedIndex==4),

          ]


      ),
      ),
    );
  }
}
