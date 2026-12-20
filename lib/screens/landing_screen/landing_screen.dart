import 'package:cached_network_image/cached_network_image.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification_center/notification_center.dart';
import '../../language_provider/language_screen.dart';
import '../widgets/custom_text.dart';
import 'landing_cubit.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  @override
  void initState() {
    super.initState();
    initialApi();
  }

  void initialApi() {
    context.read<LandingCubit>().getMenuList("1");
    context.read<LandingCubit>().getStore("1");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: LandingAppBar(callBack: initialApi),
      ),
      body: BlocBuilder<LandingCubit, LandingState>(
        builder: (context, state) {
          if (state is LandingLoading) {
            return const Center(
              child: CircularProgressIndicator(color: orangeFEBB22Color),
            );
          }
          return const Padding(
            padding: EdgeInsets.all(6),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.left,
              child: Padding(
                padding: EdgeInsets.all(6),
                child: LandingGrid(),
              ),
            ),
          );
        },
      ),
    );
  }
}

class LandingGrid extends StatelessWidget {
  const LandingGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final menuName = [
      LangStrings.homeLbl(context),
      LangStrings.onCorsLbl(context),
      LangStrings.eventLbl(context),
      LangStrings.visitStoLbl(context),
      LangStrings.donateLbl(context),
      LangStrings.myLearn(context),
    ];

    return GridView.builder(
      padding: const EdgeInsets.only(top: 10),
      itemCount: menuName.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      itemBuilder: (context, index) {
        return LandingGridItem(index: index, menuName: menuName[index]);
      },
    );
  }
}

class LandingGridItem extends StatelessWidget {
  final int index;
  final String menuName;

  const LandingGridItem({
    super.key,
    required this.index,
    required this.menuName,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: orangeFEBB22Color),
                borderRadius: BorderRadius.circular(15),
                image: const DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(
                    "assets/images/landing-page-img/first-img.jpg",
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () => _navigate(context, index),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: _gradientForIndex(index),
                  ),
                  //  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 50),
                  child: Center(
                    child: Image.asset(
                      _assetImageForIndex(index),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          CustomText(
            text: menuName,
            size: mediumFont,
            clr: const Color(0xff38761d),
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
    );
  }

  void _navigate(BuildContext context, int index) {
    const routes = [
      RouterName.homeScreen,
      RouterName.onlineCourseScreen,
      RouterName.eventsListScreen,
      RouterName.allStoreScreen,
      RouterName.navigationScreen,
      RouterName.navigationScreen,
    ];
    final arguments = index == 4
        ? 1
        : index == 5
            ? 0
            : null;
    Navigator.pushNamed(context, routes[index], arguments: arguments).then((_) {
      if (context.mounted) {
        context.read<LandingCubit>().getMenuList("1");
      }
    });
  }

  String _assetImageForIndex(int index) {
    const assets = [
      "assets/images/pngs/Go-home.svg.png",
      "assets/images/pngs/online_course.png",
      "assets/images/pngs/event_2.png",
      "assets/images/pngs/visit_store.png",
      "assets/images/pngs/more.png",
      "assets/images/pngs/my_learn.png",
    ];
    return assets[index % assets.length];
  }

  RadialGradient _gradientForIndex(int index) {
    const gradients = [
      [Colors.white24, Color(0xFFBBD0E6), Color(0xFF85B1DF), Color(0xFF458ADF)],
      [Colors.white24, Color(0xFFE4B6B6), Color(0xFFE89C9C), Color(0xFFDF6A6A)],
      [Colors.white24, Color(0xFF976B7B), Color(0xFFA85F79), Color(0xFFBA3167)],
      [Colors.white24, Color(0xff7b802b), Color(0xff818e28), Color(0xff6d7c06)],
      [Colors.white24, Color(0xFF79EAE5), Color(0xFF6ADDD1), Color(0xFF3ADFCE)],
      [Colors.white24, Color(0xFFEBF4FA), Color(0xFFA7D5F4), Color(0xFF39A2E8)],
    ];
    final colors = gradients[index % gradients.length];
    return RadialGradient(
      colors: colors,
      stops: const [0.0, 0.5, 1.0, 1.5],
      center: Alignment.center,
      radius: 0.9,
    );
  }
}

class LandingAppBar extends StatefulWidget {
  final VoidCallback callBack;

  const LandingAppBar({super.key, required this.callBack});

  @override
  State<LandingAppBar> createState() => _LandingAppBarState();
}

class _LandingAppBarState extends State<LandingAppBar> {
  @override
  void initState() {
    super.initState();
    NotificationCenter().subscribe("updateProfile", (_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: whiteFFFFFFColor,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            children: [
              Image.asset("assets/images/app_logo_2.png", height: 50),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.language, color: orangeFEBB22Color),
                onPressed: () => _showLanguageBottomSheet(context),
              ),
              const SizedBox(width: 7),
              InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, RouterName.editProfileScreen)
                        .then((_) {
                  if (context.mounted) {
                    context.read<LandingCubit>().getMenuList("1");
                  }
                }),
                child: _buildProfileImage(),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildProfileImage() {
    final imageUrl =
        "${Constants.baseUrl}${UserSessionManager.getMediaPathUrlKey()}${UserSessionManager.getMediaUniquePathUrlKey()}";
    return CachedNetworkImage(
      imageUrl: imageUrl,
      imageBuilder: (context, imageProvider) => CircleAvatar(
        backgroundImage: imageProvider,
        radius: 18,
      ),
      placeholder: (_, __) => const CircleAvatar(
        backgroundColor: whiteFFFFFFColor,
        radius: 18,
        child: CircularProgressIndicator(strokeWidth: 1),
      ),
      errorWidget: (_, __, ___) => const CircleAvatar(
        backgroundImage: AssetImage(CommonImage.defaultImg),
        radius: 18,
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) =>
          LanguageBottomSheetScreen(callBack: widget.callBack),
    );
  }
}
