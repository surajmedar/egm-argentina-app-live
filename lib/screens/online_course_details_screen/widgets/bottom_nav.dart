import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';
import '../../../constants/constant_color.dart';
import '../../../constants/constant_files.dart';
import '../../widgets/button_widget.dart';
import '../../widgets/custom_text.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final String price;
  final VoidCallback onPurchase;

  const BottomNavigationBarWidget({
    required this.price,
    required this.onPurchase,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      color: whiteFFFFFFColor,
      child: Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Row(
          children: [
            CustomText(
              text: price,
              size: mediumFont,
              clr: orangeFEBB22Color,
              fontWeight: FontWeight.w600,
            ),
            const Spacer(),
            ButtonWidget(
              text: LangStrings.purchaseLbl(context),
              containerColor: orangeFEBB22Color,
              fun: onPurchase,
              width: 140,
              height: 40,
            ),
          ],
        ),
      ),
    );
  }
}
