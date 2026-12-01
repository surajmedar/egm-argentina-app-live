import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../utils/router_name.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';

class OtpPinFieldWidget extends StatefulWidget {
  final String arguments;

  const OtpPinFieldWidget({
    Key? key,
    required this.arguments,
  }) : super(key: key);

  @override
  State<OtpPinFieldWidget> createState() => OtpPinFieldWidgetState();
}

class OtpPinFieldWidgetState extends State<OtpPinFieldWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 100,
              ),
              Center(
                child: SvgPicture.asset(
                  "$svgAssetsBasePath/lock_msg.svg",
                ),
              ),
              const SizedBox(
                height: 30,
              ),
               CustomText(
                  text: LangStrings.otpVerLbl(context),
                  size: extraLargeFont,
                  clr: black000000Color,
                  fontWeight: semiBold),
              Text(
                  LangStrings.enterOtp(context),
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontWeight: normal,
                      color: lightGrey757575Color,
                      fontSize: mediumFont,
                    ),
                  )),
              const SizedBox(
                height: 60,
              ),
              OtpTextField(
                focusedBorderColor: orangeFEBB22Color,
                enabledBorderColor: greys777777Color,
                borderRadius: BorderRadius.circular(10),
                decoration: const InputDecoration(),
                numberOfFields: 4,
                contentPadding: const EdgeInsets.only(top: 10, bottom: 10),
                margin: const EdgeInsets.only(left: 15, right: 15),
                showFieldAsBox: true,
                onCodeChanged: (String code) {
                },
              ),
              const SizedBox(
                height: 30,
              ),
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {},
                  child: Text(
                    LangStrings.resendLbl(context),
                    style: GoogleFonts.plusJakartaSans(
                        textStyle: const TextStyle(
                            color: orangeFEBB22Color,
                            fontSize: smallFont,
                            fontWeight: medium)),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              ButtonWidget(
                isLoading: false,
                text: LangStrings.confLbl(context),
                containerColor: orangeFEBB22Color,
                fun: () {
                  Navigator.pushNamed(context, RouterName.newPasswordScreen);
                },
                width: double.infinity,
                height: 45,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
