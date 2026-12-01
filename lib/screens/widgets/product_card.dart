import 'package:egmfoundation/constants/constant_color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_widget.dart';

class ProductCard extends StatelessWidget {
  final String? imagePath;
  final String? productName;
  final String? amount;
  final String? rating;
  final Function callback;

  const ProductCard(
      {super.key, this.imagePath, this.productName,
        this.amount, this.rating,
        required this.callback,
      });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: whiteFFFFFFColor,
      child: Container(
        height: 200,
        width: 200,
        // margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),color: whiteFFFFFFColor
          // border: Border.all(color: lightGreyBFBFBFColor),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildImageStack(context, imagePath, (){
                    callback();
                  }),
                  const Spacer(),
                  buildItemName(productName ?? ""),
                  const SizedBox(height: 5),
                  _buildPriceAndRating(amount ?? "0", rating ?? "0"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceAndRating(String amount, String rating) {
    return Text(
      amount,
      style: GoogleFonts.rubik(
        textStyle: const TextStyle(
            fontSize: mediumFont, fontWeight: medium, color: redEB5757Color),
      ),
    );
  }
}
