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
                child: Text(
                  "سبحان ربي الاعلى",
                  style: AppStyles.Boldwhite14.copyWith(fontSize: 36),
                ),
              ),
            ),
            SizedBox(height: 5),

            SizedBox(
              height: 480,
              width: 379,
              child: Stack(
                children: [
                  Center(
                    child: InkWell(
                      onTap: () {
                        _turns += 0.09;
                        if (counter == 33) {
                          counter = 0;
                        } else {
                          counter++;
                        }
                        setState(() {});
                      },

                      child: AnimatedRotation(
                        turns: _turns,
                        duration: const Duration(milliseconds: 300),
                        child: Image.asset(
                          ImagePath.seb7a_1,
                          width: 360,
                          height: 440,
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "سبحان الله",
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
            ),
          ],
        ),
      ),
    );
  }
}

///////////
