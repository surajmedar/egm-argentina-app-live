import 'package:egmfoundation/common_widgets/common_widgets.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:flutter/material.dart';
import '../../../constants/constant_files.dart';
import '../../../constants/font_weight.dart';

class CustomCard extends StatelessWidget {
  final String imagePath;
  final String text;

  const CustomCard({super.key, required this.imagePath, required this.text});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Container(
        decoration: commonGradientContainer(
            borderRadius: const BorderRadius.all(Radius.circular(10))),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    imagePath,
                    height: MediaQuery.of(context).size.height * 0.15,
                    width: MediaQuery.of(context).size.width * 0.6,
                    fit: BoxFit.contain,
                  ),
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
              const SizedBox(height: 20),
              Text(
                LangStrings.egmLbl(context),
                style: const TextStyle(
                  fontSize: largeFont,
                  color: whiteFFFFFFColor,
                  fontWeight: bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}