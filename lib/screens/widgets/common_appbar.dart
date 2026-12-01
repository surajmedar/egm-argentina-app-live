import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import 'custom_text.dart';

class CommonAppbar extends StatelessWidget {
  const CommonAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      padding: const EdgeInsets.only(
        left: 18.0,
        right: 18,
      ),
      decoration: commonGradientContainer(),
      child: Column(
        children: [
          const SizedBox(
            height: 50,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                        color: whiteFFFFFFColor, shape: BoxShape.circle),
                    child: const Icon(Icons.person_outline),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomText(
                              text: LangStrings.hiLbl(context),
                              size: largeFont,
                              clr: whiteFFFFFFColor,
                              fontWeight: medium),
                          const SizedBox(width: 10,),
                           CustomText(
                              text: UserSessionManager.getFName(),
                              size: largeFont,
                              clr: whiteFFFFFFColor,
                              fontWeight: medium),
                        ],
                      ),
                       CustomText(
                          text: UserSessionManager.getEmail(),
                          size: mediumFont,
                          clr: whiteFFFFFFColor,
                          fontWeight: medium),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}