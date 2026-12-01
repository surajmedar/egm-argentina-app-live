import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/screens/edit_profile_screen/edit_profile_cubit.dart';
import 'package:egmfoundation/utils/common_loader.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../language_provider/language_screen.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';

class WebViewDataModel {
  final String webUrl;
  final String title;

  WebViewDataModel({required this.webUrl, required this.title});
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EditProfileCubit>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, val) {
        if (!didPop) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RouterName.landingScreen,
            (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFFFFColor,
          automaticallyImplyLeading: false,
          toolbarHeight: 70,
          elevation: 0.0,
          flexibleSpace: AllAppBar(callBack: () {}),
          leading: Builder(
            builder:
                (context) => InkWell(
                  onTap: () => Scaffold.of(context).openDrawer(),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Image.asset(CommonImage.drawerImage, height: 40),
                  ),
                ),
          ),
        ),
        drawer: const CommonDrawer(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: BlocConsumer<EditProfileCubit, EditProfileState>(
              listener: (context, state) {
               if(state is DeleteAccountState) {
                 CommonLoading.showSnackBar(
                     context, LangStrings.profileLbl(context), SnackBarTypes.success);
                 UserSessionManager.clearSession();
                 Navigator.pushNamedAndRemoveUntil(
                   context,
                   RouterName.login,
                       (Route route) => false,
                 );
               } else if(state is EditProfileError) {
                 CommonLoading.showSnackBar(
                     context, LangStrings.failedMsg(context), SnackBarTypes.failure);
               }
              },
              builder: (context, state) {
                if (state is EditProfileLoading) {
                  return const CommonLoader();
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _buildSectionTitle(LangStrings.generalLbl(context)),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/account_circle_icon.svg",
                      ),
                      label: LangStrings.myProLbl(context),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouterName.editProfileScreen,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: const Icon(
                        Icons.lock,
                        size: largeFont,
                        color: lightGrey71717AColor,
                      ),
                      label: LangStrings.chPassLbl(context),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouterName.changePasswordScreen,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: const Icon(
                        Icons.location_on_rounded,
                        size: largeFont,
                        color: lightGrey71717AColor,
                      ),
                      label: LangStrings.manAdLbl(context),
                      onTap: () {
                        Navigator.pushNamed(context, RouterName.addressScreen);
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: const Icon(
                        Icons.favorite,
                        size: largeFont,
                        color: lightGrey71717AColor,
                      ),
                      label: LangStrings.myWishLbl(context),
                      onTap: () {
                        Navigator.pushNamed(context, RouterName.wishlistScreen);
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/order_icon.svg",
                      ),
                      label: LangStrings.myOrdLbl(context),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouterName.orderListScreen,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/order_icon.svg",
                      ),
                      label: LangStrings.myCourseLbl(context),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouterName.myCourseListScreen,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/account_circle_icon.svg",
                      ),
                      label: LangStrings.contributeLbl(context),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouterName.contributeScreen,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        height: 30,
                        width: 30,
                        color: Colors.grey,
                        "$svgAssetsBasePath/delete-user.svg",
                      ),
                      label: LangStrings.accountDelete(context),
                      onTap: () {
                        showAccountDeleteDialog(context, () {
                          Navigator.of(context).pop();
                          cubit.getUserDelete();
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildSectionTitle(LangStrings.supLbl(context)),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: const Icon(
                        Icons.language,
                        size: largeFont,
                        color: lightGrey71717AColor,
                      ),
                      label: LangStrings.langLbl(context),
                      onTap: () => _showLanguageBottomSheet(),
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/privacy_policy_icon.svg",
                      ),
                      label: LangStrings.dataProtection(context),
                      onTap: () {
                        Navigator.pushNamed(context, RouterName.dataPrivacy);
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/terms_condition.svg",
                      ),
                      label: LangStrings.cookieProtection(context),
                      onTap: () {
                        Navigator.pushNamed(context, RouterName.cookiePolicy);
                      },
                    ),
                    const SizedBox(height: 10),
                    _buildProfileOption(
                      icon: SvgPicture.asset(
                        "$svgAssetsBasePath/terms_condition.svg",
                      ),
                      label: LangStrings.returnPolicy(context),
                      onTap: () {
                        Navigator.pushNamed(context, RouterName.returnPolicy);
                      },
                    ),
                    const SizedBox(height: 20),
                    buildLogoutOption(context, () => showLogoutDialog(context)),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.rubik(
        textStyle: const TextStyle(
          fontWeight: semiBold,
          fontSize: mediumFont,
          color: lightGrey71717AColor,
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required Widget icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        width: double.infinity,
        decoration: BoxDecoration(
          color: whiteFFFFFFColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: lightGreyBFBFBFColor),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Row(
                children: [
                  icon,
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: GoogleFonts.rubik(
                      textStyle: const TextStyle(
                        fontSize: mediumFont,
                        color: lightGrey71717AColor,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(
                Icons.arrow_forward_ios_sharp,
                color: lightGrey71717AColor,
                size: largeFont,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(callBack: () {});
      },
    );
  }
}
