
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  final double size;
  final String text;
  final FontWeight fontWeight;
  final Color  clr;
  final TextAlign? textAlign;
  final int? maxLine;
  final TextOverflow? overFlow;
  final FontStyle? fontStyle;

  const CustomText(
      {Key? key,
        required this.text,
        required this.size,
        required this.clr,
        required this.fontWeight,
        this.textAlign,
        this.maxLine,
        this.overFlow,
        this.fontStyle,
      })
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: overFlow,
      text.stripHtml(),
      textAlign: textAlign,
      maxLines: maxLine,
      style: GoogleFonts.poppins(
        textStyle: TextStyle(
          fontWeight: fontWeight,
          color: clr,
          fontSize: size,
         fontStyle: fontStyle
        ),
      ),
    );
  }
}