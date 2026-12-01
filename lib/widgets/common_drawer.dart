import 'package:cached_network_image/cached_network_image.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../constants/constant_color.dart';
import '../constants/constant_files.dart';
import '../constants/font_weight.dart';
import '../network/constants.dart';
import '../screens/widgets/custom_text.dart';
import '../utils/router_name.dart';
import '../utils/user_session_manager.dart';

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({
    super.key,
  });

  void navigateToScreen(BuildContext context, int index) {
    final routeName = [
      RouterName.homeScreen,
      RouterName.onlineCourseScreen,
      RouterName.eventsListScreen,
      RouterName.allStoreScreen,
      RouterName.navigationScreen,
      RouterName.contactUs,
      RouterName.navigationScreen,
      RouterName.addressScreen,
      RouterName.allBlogScreen,
      RouterName.eventRegisterListScreen,

    ][index];
    final arguments = index == 4 ? 1 : index == 6 ? 0 : null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(
        context,
        routeName,
        arguments: arguments,
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    final List<String> menuName = [
      LangStrings.homeLbl(context),
      LangStrings.onCorsLbl(context),
      LangStrings.eventLbl(context),
      LangStrings.visitStoLbl(context),
      LangStrings.donateLbl(context),
      LangStrings.contactLbl(context),
      LangStrings.myLearn(context),
      LangStrings.manAdLbl(context),
      LangStrings.blogLbl(context),
      LangStrings.eventRegistrationList(context)
    ];
    return Drawer(
      child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0D47A1),
                Color(0xFF0D47A1),
                Color(0xFF0D47A1),
                Color(0xFF1976D2),
                Color(0xFF1E88E5),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Material(
                    elevation: 4.0, // Adjust elevation as needed
                    shape: const CircleBorder(),
                    child: Container(
                      height: 60,
                      decoration: const BoxDecoration(
                        color: whiteFFFFFFColor,
                        shape: BoxShape.circle,
                      ),
                      child: CachedNetworkImage(
                        imageUrl: "${Constants.baseUrl}${UserSessionManager.getMediaPathUrlKey()}${UserSessionManager.getMediaUniquePathUrlKey()}",
                        placeholder: (context, url) => Center(
                          child: Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: whiteFFFFFFColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: orangeFEBB22Color),
                            ),
                            child: const CircularProgressIndicator(strokeWidth: 1),
                          ),
                        ),
                        errorWidget: (context, url, error) {
                          return Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: whiteFFFFFFColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: orangeFEBB22Color),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                CommonImage.defaultImg,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                        imageBuilder: (context, imageProvider) {
                          return ProfileImgView(
                              height: 60,
                              width: 60,
                              imageProvider: imageProvider);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 20,),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          textAlign: TextAlign.start,
                          maxLine: 3,
                          text:
                          "${UserSessionManager.getFName()} ${UserSessionManager.getLName()}" ,
                          size: mediumFont,
                          fontWeight: FontWeight.bold,
                          clr: CupertinoColors.white,
                        ),
                        CustomText(
                          textAlign: TextAlign.start,
                          maxLine: 3,
                          text:
                          UserSessionManager.getEmail() ,
                          size: smallFont,
                          fontWeight: normal,
                          clr: CupertinoColors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Divider(
                  height: 1,
                  color: Colors.white,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: menuName.length,
                  itemBuilder: (BuildContext context, int index) {
                    return InkWell(
                      onTap: () {
                        if(menuName[index] == LangStrings.logLbl(context)){
                          showLogoutDialog(context);
                        } else {
                          navigateToScreen(context, index);
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                             Icon(getMenuIcon(context, menuName[index]),
                              color: CupertinoColors.white,),
                            const SizedBox(width: 20,),
                            CustomText(
                              text:
                              menuName[index],
                              size: mediumFont,
                              fontWeight: normal,
                              clr: CupertinoColors.white,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, RouterName.navigationScreen, arguments: 2);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(Icons.settings,
                        color: CupertinoColors.white,),
                      const SizedBox(width: 20,),
                      CustomText(
                        text:
                        LangStrings.settingLbl(context),
                        size: mediumFont,
                        fontWeight: normal,
                        clr: CupertinoColors.white,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: (){
                    showLogoutDialog(context);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(Icons.logout,
                        color: CupertinoColors.white,),
                      const SizedBox(width: 20,),
                      CustomText(
                        text:
                        LangStrings.logLbl(context),
                        size: mediumFont,
                        fontWeight: normal,
                        clr: CupertinoColors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }
  IconData getMenuIcon(BuildContext context, String title) {
    final iconMap = {
      LangStrings.homeLbl(context): Icons.home,
      LangStrings.onCorsLbl(context): Icons.book,
      LangStrings.eventLbl(context): Icons.event,
      LangStrings.visitStoLbl(context): Icons.store,
      LangStrings.donateLbl(context): Icons.card_giftcard,
      LangStrings.contactLbl(context): Icons.contact_page_outlined,
      LangStrings.myLearn(context): Icons.menu_book_sharp,
      LangStrings.manAdLbl(context): Icons.mail_outline,
      LangStrings.blogLbl(context): Icons.note_alt_outlined
    };
    return iconMap[title] ?? Icons.home;
  }
}

class ProfileImgView extends StatelessWidget {
  final ImageProvider<Object> imageProvider;
  final double? height;
  final double? width;

  const ProfileImgView({
    super.key,
    required this.imageProvider,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width, // and a width
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: orangeFEBB22Color, width: 2),
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}