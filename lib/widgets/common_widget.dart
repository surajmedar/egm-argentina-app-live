import 'package:egmfoundation/constants/assets_base_path.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../common_widgets/common_widgets.dart';
import '../constants/constant_color.dart';
import '../constants/font_weight.dart';
import '../screens/widgets/custom_text.dart';

Row commonRow(
    {String? leftName, String? rightName, required Function callBack}) {
  return Row(
    children: [
      Text(
        leftName ?? "",
        style: GoogleFonts.rubik(
          textStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: largeFont,
          ),
        ),
      ),
      const Spacer(),
      InkWell(
        onTap: () {
          callBack();
        },
        child: Text(
          rightName ?? "",
          style: GoogleFonts.rubik(
            textStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: mediumFont,
              color: orangeFEBB22Color,
            ),
          ),
        ),
      ),
    ],
  );
}

Widget buildImageStack(BuildContext context, imagePath, Function callback) {
  return GestureDetector(
    onTap: () {
      callback();
    },
    child: SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      height: 100,
      child: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: assetImage(imgPath: imagePath, height: 30, width: 30)),
    ),
  );
}

Widget buildItemName(String productName, {double? fontWeight, double? fontSize, Color? color}) {
  return Text(
    productName,
    overflow: TextOverflow.ellipsis,
    style: GoogleFonts.rubik(
      textStyle:
          TextStyle(fontSize: fontSize ?? mediumFont, fontWeight: fontWeight != null ? normal : medium, color: color),
    ),
  );
}

Widget buildLogoutOption(BuildContext context, Function callback) {
  return InkWell(
    onTap: () {
      showLogoutDialog(context);
    },
    child: SizedBox(
      height: 40,
      child: Row(
        children: [
          SvgPicture.asset("$svgAssetsBasePath/logout_icon.svg"),
          const SizedBox(width: 10),
          Text(
            LangStrings.logLbl(context),
            style: GoogleFonts.rubik(
              textStyle: const TextStyle(
                fontSize: mediumFont,
                color: redEB5757Color,
                fontWeight: medium,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

void showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.all(15.0),
      child: Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: whiteFFFFFFColor,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 25, 0, 25),
              child: Column(
                children: <Widget>[
                  SvgPicture.asset(
                    "$svgAssetsBasePath/alert_red_icon.svg",
                    height: 35,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    LangStrings.plConLbl(context),
                    style: GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        color: lightGrey71717AColor,
                        fontWeight: semiBold,
                        fontSize: extraLargeFont,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    LangStrings.areSurLogLbl(context),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        fontSize: mediumFont,
                        color: lightGrey71717AColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: lightGrey71717AColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          minimumSize: const Size(85, 35),
                        ),
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: Text(
                          LangStrings.noLbl(context),
                          style: GoogleFonts.rubik(
                            textStyle: const TextStyle(
                              color: whiteFFFFFFColor,
                              fontWeight: semiBold,
                              fontSize: mediumFont,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: orangeFEBB22Color,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          minimumSize: const Size(85, 35),
                        ),
                        onPressed: () async {
                          UserSessionManager.clearSession();
                          Navigator.pushNamedAndRemoveUntil(context,
                              RouterName.login, (Route route) => false);
                        },
                        child: Text(
                          LangStrings.yesLbl(context),
                          style: GoogleFonts.rubik(
                            textStyle: const TextStyle(
                              color: whiteFFFFFFColor,
                              fontWeight: semiBold,
                              fontSize: mediumFont,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

void showAccountDeleteDialog(BuildContext context, Function callback) {
  showDialog(
    context: context,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.all(15.0),
      child: Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: whiteFFFFFFColor,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 25, 0, 25),
              child: Column(
                children: <Widget>[
                  SvgPicture.asset(
                    "$svgAssetsBasePath/alert_red_icon.svg",
                    height: 35,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    LangStrings.plConLbl(context),
                    style: GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        color: lightGrey71717AColor,
                        fontWeight: semiBold,
                        fontSize: extraLargeFont,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                   LangStrings.doYouWantToDeleteYourAccount(context),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        fontSize: mediumFont,
                        color: lightGrey71717AColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: lightGrey71717AColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          minimumSize: const Size(85, 35),
                        ),
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: Text(
                          LangStrings.noLbl(context),
                          style: GoogleFonts.rubik(
                            textStyle: const TextStyle(
                              color: whiteFFFFFFColor,
                              fontWeight: semiBold,
                              fontSize: mediumFont,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: orangeFEBB22Color,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          minimumSize: const Size(85, 35),
                        ),
                        onPressed: () {
                          callback();
                        },
                        child: Text(
                          LangStrings.yesLbl(context),
                          style: GoogleFonts.rubik(
                            textStyle: const TextStyle(
                              color: whiteFFFFFFColor,
                              fontWeight: semiBold,
                              fontSize: mediumFont,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Container noDataFoundView(BuildContext context, {String? textString}) {
  return Container(
    padding: const EdgeInsets.all(20.0),
    color: whiteFFFFFFColor,
    child: Center(
      child: CustomText(
        text: textString ?? LangStrings.noDataLbl(context),
        size: mediumFont,
        clr: greys6F6F6FColor,
        fontWeight: bold,
        textAlign: TextAlign.start,
      ),
    ),
  );
}

AlertDialog alertDialogOfImage(String imgPath, BuildContext context) {
  return AlertDialog(
    alignment: Alignment.center,
    contentPadding: EdgeInsets.zero,
    backgroundColor: Colors.grey[900], // Change to your desired color
    content: Stack(
      children: [
        InteractiveViewer(
          panEnabled: false, // Set it to false
          boundaryMargin: const EdgeInsets.all(0),
          child: assetImage(
            imgPath: imgPath,
            height: 30,
            width: 30,
          ),
        ),
        Positioned(
          left: 8,
          top: 8,
          child: Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.close,
                size: largeMediumFont,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
