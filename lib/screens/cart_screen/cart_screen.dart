import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/screens/cart_screen/cart_list_cubit.dart';
import 'package:egmfoundation/screens/widgets/custom_text.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:notification_center/notification_center.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_files.dart';
import '../../injection.dart';
import '../../language_provider/language_screen.dart';
import '../../network/constants.dart';
import '../../utils/common_loader.dart';
import '../../utils/router_name.dart';
import '../../utils/user_session_manager.dart';
import '../../widgets/common_drawer.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    initialApi();
  }

  initialApi() {
    context.read<CartListCubit>().getCartList(true);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartListCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(
          callBack: () {
            initialApi();
          },
        ),
        leading: Builder(
            builder: (context) => InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Image.asset(
                    CommonImage.drawerImage,
                    height: 30,
                  ),
                ))),
      ),
      drawer: const CommonDrawer(),
      body: BlocConsumer<CartListCubit, CartListState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is CartListLoading) {
            return const CommonLoader();
          }
          return cubit.cartProductList!.isEmpty || cubit.cartProductList == null
              ? Center(
                  child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/pngs/empty-cart.png',
                        height: 100,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomText(
                          text: "${LangStrings.noItemLbl(context)} !!!",
                          size: extraLargeFont,
                          clr: yellowDDA21CColor,
                          // overFlow: TextOverflow.ellipsis,
                          fontWeight: semiBold),
                    ],
                  ),
                ))
              : SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ListView.separated(
                          separatorBuilder: (context, index) => const SizedBox(
                            height: 5,
                          ),
                          itemCount: cubit.cartProductList?.length ?? 0,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Card(
                              child: Container(
                                padding: const EdgeInsets.all(15),
                                decoration: const BoxDecoration(
                                    color: whiteFFFFFFColor,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10))),
                                child: Row(
                                  children: [
                                    Material(
                                      elevation: 2,
                                      child: SizedBox(
                                        height: 70,
                                        width: 60,
                                        child: assetImage(
                                            width: 20,
                                            height: 20,
                                            imgPath:
                                                "${Constants.baseUrl}${cubit.cartProductList?[index].productImage}"),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                child: CustomText(
                                                    text: cubit
                                                            .cartProductList?[
                                                                index]
                                                            .productName ??
                                                        "",
                                                    size: smallFont,
                                                    clr: lightGrey4A4A4AColor,
                                                    // overFlow: TextOverflow.ellipsis,
                                                    fontWeight: semiBold),
                                              ),
                                              InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (ctx) => Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(15.0),
                                                        child: Center(
                                                          child: Container(
                                                            width:
                                                                double.infinity,
                                                            margin:
                                                                const EdgeInsets
                                                                    .all(16),
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                              color:
                                                                  whiteFFFFFFColor,
                                                            ),
                                                            child:
                                                                SingleChildScrollView(
                                                              child: Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .fromLTRB(
                                                                        0,
                                                                        25,
                                                                        0,
                                                                        25),
                                                                child: Column(
                                                                  children: <Widget>[
                                                                    SvgPicture
                                                                        .asset(
                                                                      "$svgAssetsBasePath/alert_red_icon.svg",
                                                                      height:
                                                                          35,
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            10),
                                                                    Text(
                                                                      LangStrings
                                                                          .plConLbl(
                                                                              context),
                                                                      style: GoogleFonts
                                                                          .rubik(
                                                                        textStyle:
                                                                            const TextStyle(
                                                                          color:
                                                                              lightGrey71717AColor,
                                                                          fontWeight:
                                                                              semiBold,
                                                                          fontSize:
                                                                              extraLargeFont,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            10),
                                                                    Text(
                                                                      LangStrings
                                                                          .deleteItemLbl(
                                                                              context),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: GoogleFonts
                                                                          .rubik(
                                                                        textStyle:
                                                                            const TextStyle(
                                                                          fontSize:
                                                                              mediumFont,
                                                                          color:
                                                                              lightGrey71717AColor,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            40),
                                                                    Row(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      children: [
                                                                        ElevatedButton(
                                                                          style:
                                                                              ElevatedButton.styleFrom(
                                                                            backgroundColor:
                                                                                lightGrey71717AColor,
                                                                            elevation:
                                                                                0,
                                                                            shape:
                                                                                RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(10.0),
                                                                            ),
                                                                            minimumSize:
                                                                                const Size(85, 35),
                                                                          ),
                                                                          onPressed: () =>
                                                                              Navigator.of(ctx).pop(),
                                                                          child:
                                                                              Text(
                                                                            LangStrings.noLbl(context),
                                                                            style:
                                                                                GoogleFonts.rubik(
                                                                              textStyle: const TextStyle(
                                                                                color: whiteFFFFFFColor,
                                                                                fontWeight: semiBold,
                                                                                fontSize: mediumFont,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        const SizedBox(
                                                                            width:
                                                                                10),
                                                                        ElevatedButton(
                                                                          style:
                                                                              ElevatedButton.styleFrom(
                                                                            backgroundColor:
                                                                                orangeFEBB22Color,
                                                                            elevation:
                                                                                0,
                                                                            shape:
                                                                                RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(10.0),
                                                                            ),
                                                                            minimumSize:
                                                                                const Size(85, 35),
                                                                          ),
                                                                          onPressed:
                                                                              () async {
                                                                            Navigator.pop(context);
                                                                            cubit.deleteCart(cubit.cartProductList?[index].cartProductMappingId.toString());
                                                                          },
                                                                          child:
                                                                              Text(
                                                                            LangStrings.yesLbl(context),
                                                                            style:
                                                                                GoogleFonts.rubik(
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
                                                  },
                                                  child: const Icon(
                                                      Icons.cancel,
                                                      size: toExtraXLargeFont,
                                                      color: blue56CCF2Color))
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 6,
                                          ),
                                          Row(
                                            children: [
                                              CustomText(
                                                  text:
                                                      ("${LangStrings.priceLbl(context)} : "),
                                                  size: mediumFont,
                                                  clr: Colors.red,
                                                  fontWeight: semiBold),
                                              CustomText(
                                                  text: getAmount(
                                                      "${cubit.cartProductList?[index].salePrice ?? 0}"),
                                                  size: smallFont,
                                                  clr: Colors.red,
                                                  fontWeight: semiBold)
                                            ],
                                          ),
                                          Visibility(
                                            visible: cubit
                                                .cartProductList?[
                                            index]
                                                .productTypeId !=
                                                2 &&
                                                cubit
                                                    .cartProductList?[
                                                index]
                                                    .productTypeId !=
                                                    null,
                                            child: Row(
                                              children: [
                                                InkWell(
                                                  onTap: () {
                                                    if (compareQuantity(
                                                        cubit
                                                            .cartProductList?[
                                                        index]
                                                            .quantity,
                                                        1)) {
                                                      cubit.cartProductUpdate(
                                                          cartProductMappingId: cubit
                                                              .cartProductList?[
                                                          index]
                                                              .cartProductMappingId,
                                                          productId: cubit
                                                              .cartProductList?[
                                                          index]
                                                              .productId,
                                                          quantity: quantitySubtract(
                                                              cubit
                                                                  .cartProductList?[
                                                              index]
                                                                  .quantity,
                                                              1));
                                                    }
                                                  },
                                                  child: Container(
                                                    padding:
                                                    const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 7),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius
                                                            .circular(
                                                            5),
                                                        color:
                                                        blue56CCF2Color),
                                                    child: const CustomText(
                                                        text: "-",
                                                        size: largeMediumFont,
                                                        clr:
                                                        whiteFFFFFFColor,
                                                        fontWeight:
                                                        semiBold),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 4,
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 15),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                      BorderRadius
                                                          .circular(5),
                                                      color:
                                                      blue56CCF2Color),
                                                  child: CustomText(
                                                      text:
                                                      "${cubit.cartProductList?[index].quantity}",
                                                      size: largeMediumFont,
                                                      clr: whiteFFFFFFColor,
                                                      fontWeight: semiBold),
                                                ),
                                                const SizedBox(
                                                  width: 4,
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    cubit.cartProductUpdate(
                                                        cartProductMappingId: cubit
                                                            .cartProductList?[
                                                        index]
                                                            .cartProductMappingId,
                                                        productId: cubit
                                                            .cartProductList?[
                                                        index]
                                                            .productId,
                                                        quantity: quantityAddition(
                                                            cubit
                                                                .cartProductList?[
                                                            index]
                                                                .quantity,
                                                            1));
                                                  },
                                                  child: Container(
                                                    padding:
                                                    const EdgeInsets
                                                        .symmetric(
                                                        vertical: 0,
                                                        horizontal: 7),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius
                                                            .circular(
                                                            5),
                                                        color:
                                                        blue56CCF2Color),
                                                    child: const CustomText(
                                                        text: "+",
                                                        size: largeMediumFont,
                                                        clr:
                                                        whiteFFFFFFColor,
                                                        fontWeight:
                                                        semiBold),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
        },
      ),
      bottomNavigationBar: BlocBuilder<CartListCubit, CartListState>(
        builder: (context, state) {
          return _buildBottomNavigationBar(cubit);
        },
      ),
    );
  }

  quantityAddition(a, b) {
    return a + b;
  }

  quantitySubtract(a, b) {
    return a - b;
  }

  compareQuantity(a, b) {
    return a > b;
  }

  Widget _buildBottomNavigationBar(CartListCubit cubit) {
    return BlocBuilder<CartListCubit, CartListState>(
      builder: (context, state) {
        if (state is CartListLoading) {
          return const CommonLoader();
        }
        return Visibility(
          visible: cubit.cartProductList!.isEmpty ? false : true,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Container(
                width: double.infinity,
                height: 125,
                padding: const EdgeInsets.all(15),
                decoration: const BoxDecoration(
                    color: whiteFFFFFFColor,
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        cubit.deleteAllCart().then((val) {
                          cubit.getCartList(true);
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                            color: Colors.orange,
                            borderRadius:
                                BorderRadius.all(Radius.circular(10))),
                        width: double.infinity,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(
                                text: LangStrings.delAllLbl(context),
                                size: largeMediumFont,
                                clr: whiteFFFFFFColor,
                                fontWeight: medium),
                            const SizedBox(
                              width: 10,
                            ),
                            const Icon(
                              Icons.delete_forever_outlined,
                              color: whiteFFFFFFColor,
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: const BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.all(Radius.circular(10))),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                              text: getAmount(
                                  "${cubit.cartModel?.totalProductPrice ?? 0}"),
                              size: largeMediumFont,
                              clr: whiteFFFFFFColor,
                              fontWeight: medium),
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                      context, RouterName.checkoutScreen,
                                      arguments: cubit.cartModel)
                                  .then((val) {
                                cubit.getCartList(true);
                              });
                            },
                            child: Container(
                              width: 120,
                              height: 30,
                              decoration: BoxDecoration(
                                  color: whiteFFFFFFColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Center(
                                child: Text(
                                  LangStrings.checkoutLbl(context),
                                  style: GoogleFonts.poppins(
                                    textStyle: const TextStyle(
                                      fontWeight: bold,
                                      fontSize: mediumFont,
                                      color: Colors.orange,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AllAppBar extends StatefulWidget {
  final Function callBack;

  const AllAppBar({
    super.key,
    required this.callBack,
  });

  @override
  State<AllAppBar> createState() => _AllAppBarState();
}

class _AllAppBarState extends State<AllAppBar> {
  @override
  void initState() {
    NotificationCenter().subscribe("updateProfile", (_) {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 148,
      color: whiteFFFFFFColor,
      padding: const EdgeInsets.only(left: 18.0, right: 18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            children: [
              Container(
                  margin: const EdgeInsets.only(left: 60),
                  color: Colors.white,
                  child:
                      Image.asset("assets/images/app_logo_2.png", height: 50)),
              const SizedBox(
                width: 20,
              ),
              const Spacer(),
              InkWell(
                  onTap: () {
                    showLanguageBottomSheet(
                      context,
                      callBack: () {
                        widget.callBack();
                      },
                    );
                  },
                  child: const Icon(
                    Icons.language,
                    color: orangeFEBB22Color,
                  )),
              const SizedBox(
                width: 7,
              ),
              BlocProvider(
                create: (context) => getIt<CartListCubit>(),
                child: const CommonCart(),
              ),
              Container(
                height: 35,
                decoration: BoxDecoration(
                    color: whiteFFFFFFColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: orangeFEBB22Color)),
                child: InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, RouterName.editProfileScreen);
                  },
                  child: Container(
                    height: 35,
                    decoration: BoxDecoration(
                      color: whiteFFFFFFColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: orangeFEBB22Color),
                    ),
                    child: CachedNetworkImage(
                      imageUrl:
                          "${Constants.baseUrl}${UserSessionManager.getMediaPathUrlKey()}${UserSessionManager.getMediaUniquePathUrlKey()}",
                      placeholder: (context, url) => Center(
                        child: Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: whiteFFFFFFColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: orangeFEBB22Color),
                          ),
                          child:
                              const CircularProgressIndicator(strokeWidth: 1),
                        ),
                      ),
                      errorWidget: (context, url, error) {
                        return Container(
                          height: 35,
                          width: 35,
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
                        return Container(
                          height: 35, // Ensure the container has a height
                          width: 35, // and a width
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  void showLanguageBottomSheet(BuildContext context,
      {required Function callBack}) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(
          callBack: () {
            callBack();
          },
        );
      },
    );
  }
}
