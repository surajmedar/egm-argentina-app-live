import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';


class ButtonWidget extends StatelessWidget {
  const ButtonWidget(
      {Key? key,
        required this.text,
        required this.containerColor,
        required this.fun,
        required this.width,
        required this.height,
        this.isLoading,
      })
      : super(key: key);
  final String text;
  final Color containerColor;
  final Function() fun;
  final double width;
  final double height;
  final bool? isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        if(isLoading == false){
          fun();
        }
      },
      child: Container(
       // width: width,
        height: height,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF0000),
              Color(0xFFFF7878),
              Color(0xFFFF0000),
              Color(0xFFFF7878),
              Color(0xFFFF0000),
            ], // Adjust the colors to match your image
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
            color: redF15151Color, borderRadius: BorderRadius.circular(10)),
        child: Center(
          child: isLoading == true ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2,)
          ) :
          Text(
            textAlign: TextAlign.center,
            text, style:  GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontWeight: bold,
              fontSize: mediumFont,
              color: whiteFFFFFFColor,
            ),
          ),
          ),
        ),
      ),
    );
  }
}