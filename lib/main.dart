import 'package:flutter/material.dart';
import 'package:islamy/screens/onBoardingScreen.dart';
import 'package:islamy/screens/quraan_view.dart';
import 'package:islamy/screens/sebha_screen.dart';


import 'screens/home.dart';

void main() {


  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
home: OnBoardingScreen(),
      routes:{
  QuraanView.rootName:(context)=> QuraanView(),
      "home":(context)=> Home()


    } ,

    );
  }
}