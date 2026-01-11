import 'package:flutter/material.dart';
import 'package:islamy/utilities/colors.dart';
import 'package:islamy/utilities/image_paths.dart';
import 'package:islamy/utilities/text_styel.dart';

class SebhaScreen extends StatefulWidget {
  const SebhaScreen({super.key});

  @override
  State<SebhaScreen> createState() => _SebhaScreenState();
}

class _SebhaScreenState extends State<SebhaScreen> {
  int counter = 0;
  double _turns = 0;
List <String> azkar=["سبحان الله","الله اكبر", "الحمد لله"];

int index=0;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(ImagePath.islamicNewYear),
        ),
      ),
      child: Scaffold(
        backgroundColor: AppColors.black.withAlpha(180),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(ImagePath.islayLogo,height: 160,

            ),
            Container(
              width: double.infinity,
              child: Center(
                child:Image.asset("assets/images/سَبِّحِ اسْمَ رَبِّكَ الأعلى.png"),
                  
                ),
              ),


            Stack(
              children: [Positioned(top:-30,left:170,
                  child: Image.asset(ImagePath.Maskgroup,width: 85,height: 145,)),
                Padding(
                  padding: const EdgeInsets.only(left:20.0,top:50),
                  child: SizedBox(
                    child: InkWell(
                      onTap: () {
                        _turns += 0.09;
                        if (counter == 33) {
                          counter = 0;
                          index==2?index=0:index++;
                        } else {
                          counter++;
                        }
                        setState(() {});
                      },

                      child: AnimatedRotation(
                        turns: _turns,
                        duration: const Duration(milliseconds: 300),
                        child: Image.asset(
                        "assets/images/SebhaBody 1.png",
                          width: 360,
                          height: 440,
                        ),
                      ),
                    ),
                  ),
                ),
               Positioned(
                 top: 180,
                  left:130,
                  child: Text(azkar[index]
                    ,
                    style: AppStyles.Boldwhite14.copyWith(fontSize: 30),
                  ),
                ),
                Positioned(
                  top: 300,
                  left: 180,
                  child: Text(
                    "$counter",
                    style: AppStyles.Boldwhite14.copyWith(fontSize: 30),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

///////////
