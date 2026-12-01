import 'package:egmfoundation/common_widgets/common_widgets.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';

class CustomSecondCard extends StatelessWidget {
  final String imagePath;
  final String text;

  const CustomSecondCard({super.key, required this.imagePath, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: commonRedGradient(),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
               Text(
                LangStrings.stepCardTitleLbl(context),
                style: const TextStyle(
                  fontSize: largeMediumFont,
                  color: whiteFFFFFFColor,
                  fontWeight: bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                text,
                textAlign: TextAlign.start,
                style: const TextStyle(
                  fontSize: mediumFont,
                  color: whiteFFFFFFColor,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Image.asset(
                      "assets/images/handshake.png"
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LangStrings.networkingLbl(context),
                        textAlign: TextAlign.start,
                        style: const TextStyle(
                          fontSize: mediumFont,
                          color: whiteFFFFFFColor,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Text(
                        LangStrings.step1Lbl(context),
                        style: const TextStyle(
                          fontSize: largeMediumFont,
                          color: whiteFFFFFFColor,
                          fontWeight: bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}