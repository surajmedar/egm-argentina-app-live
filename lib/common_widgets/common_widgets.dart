import 'package:cached_network_image/cached_network_image.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/screens/login_screen/login_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:notification_center/notification_center.dart';
import '../constants/constant_color.dart';
import '../constants/font_weight.dart';
import '../injection.dart';
import '../language_provider/language_screen.dart';
import '../screens/cart_screen/cart_list_cubit.dart';
import '../screens/widgets/custom_text.dart';

Widget assetImage(
    {String? imgPath, double? height, double? width, String? defaultImg}) {
  return CachedNetworkImage(
    imageUrl: imgPath ?? "",
    placeholder: (context, url) => Center(
      child: SizedBox(
          height: height,
          width: width,
          child: const CircularProgressIndicator()),
    ),
    errorWidget: (context, url, error) => Image.asset(
      defaultImg ?? CommonImage.defaultImg,
      fit: BoxFit.cover,
    ),
    imageBuilder: (context, imageProvider) => Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
        ),
      ),
    ),
  );
}

showErrorMessage(LoginError state, BuildContext context) {
  final snackBar = SnackBar(
    content: CustomText(
      text: state.message ?? "",
      clr: whiteFFFFFFColor,
      fontWeight: semiBold,
      size: smallFont,
    ),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

BoxDecoration commonGradientContainer({BorderRadius? borderRadius}) {
  return BoxDecoration(
    borderRadius: borderRadius,
    gradient: const LinearGradient(
      colors: [
        Color(0xFF0D47A1),
        Color(0xFF0D47A1),
        Color(0xFF1976D2),
        Color(0xFF1976D2),
        Color(0xFF0D47A1),
      ], // Adjust the colors to match your image
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}

LinearGradient commonRedGradient() {
  return const LinearGradient(
    colors: [
      Color(0xFFF57B77),
      Color(0xFFEE544B),
      Color(0xFFEC4743),
      Color(0xFFF1433E),
    ], // Adjust the colors to match your image
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}


AppBar appbarWidget({String? appbarName, required BuildContext context, required Function() callBack}) {
  void showLanguageBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(
          callBack: ()=> callBack(),);
      },
    );
  }

  return AppBar(
    backgroundColor: orangeFEBB22Color,
    centerTitle: true,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => Navigator.pop(context),
      color: whiteFFFFFFColor,
    ),
    title: CustomText(
        text: appbarName ?? "",
        size: extraLargeFont,
        clr: whiteFFFFFFColor,
        fontWeight: medium),
    actions: [
      InkWell(
          onTap: () {
            showLanguageBottomSheet();
          },
          child: const Icon(
            Icons.language,
            color: whiteFFFFFFColor,
          )),
      BlocProvider(
        create: (context) => getIt<CartListCubit>(),
        child: const CommonCart(),
      )
    ],
  );
}

class CommonCart extends StatefulWidget {
  const CommonCart({
    super.key,
  });

  @override
  State<CommonCart> createState() => _CommonCartState();
}

class _CommonCartState extends State<CommonCart> {
  @override
  void initState() {
    context.read<CartListCubit>().cartCount();
    NotificationCenter().subscribe('updateCounter', _updateCounter);
    super.initState();
  }

  void _updateCounter(int data) {
    if(mounted) {
      context.read<CartListCubit>().cartCount();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      final count = context.watch<CartListCubit>();
      return
        Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(5),
              child: InkWell(
                onTap: (){
                  Navigator.popAndPushNamed(context, RouterName.cartScreen);
                },
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: orangeFEBB22Color,
                ),
              ),
            ),
            Positioned(
                top: -5,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: redE74C3CColor),
                  child: CustomText(
                    text: count.cartTotalCount ?? "0",
                    clr: whiteFFFFFFColor,
                    size: smallFont,
                    fontWeight: bold,
                  ),
                ))
          ],
        ),
      );
    });
  }
}

customDate(String? apiDate){
  var date1 = DateTime.parse(apiDate ?? "");
  var formattedDate = DateFormat('MMMM d yyyy').format(date1);
  return formattedDate;
}




