import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/wishlist_screen/wish_list_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<WishListCubit>().getWishList();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<WishListCubit>();
    return Scaffold(
      backgroundColor: appBackColor,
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
      body: BlocConsumer<WishListCubit, WishListState>(
        listener: (context, state) {
          if (state is WishListRemoved) {
            CommonLoading.showSnackBar(context,
                LangStrings.wishlistRemoveVali(context), SnackBarTypes.success);
          }
        },
        builder: (context, state) {
          if (state is WishListLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: orangeFEBB22Color,
              ),
            );
          }
          return (cubit.listOfWish?.isEmpty ?? false) ||
                  cubit.listOfWish?.length == null
              ? Center(
                  child: CustomText(
                      text: LangStrings.noDataLbl(context),
                      size: largeMediumFont,
                      clr: black000000Color,
                      fontWeight: semiBold),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: cubit.listOfWish?.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                            context, RouterName.orderDetailScreen,
                            arguments: ProductDetailsData(
                              productId:
                                  cubit.listOfWish?[index].productId ?? 0,
                              mediaPath:
                                  cubit.listOfWish?[index].mediaPath ?? "",
                              mediaUniqueName:
                                  cubit.listOfWish?[index].mediaUniqueName ??
                                      "",
                            ));
                      },
                      child: Card(
                        color: whiteFFFFFFColor,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 70,
                                width: 70,
                                child: assetImage(
                                  imgPath:
                                      "${Constants.baseUrl}${cubit.listOfWish?[index].mediaPath}${cubit.listOfWish?[index].mediaUniqueName}",
                                  height: 30,
                                  width: 30,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 150,
                                    child: CustomText(
                                        text: cubit.listOfWish?[index]
                                                .productName ??
                                            "",
                                        overFlow: TextOverflow.ellipsis,
                                        size: mediumFont,
                                        clr: black000000Color,
                                        fontWeight: semiBold),
                                  ),
                                  CustomText(
                                      text: cubit.listOfWish?[index]
                                              .categoryName ??
                                          "",
                                      size: mediumFont,
                                      clr: black000000Color,
                                      overFlow: TextOverflow.ellipsis,
                                      maxLine: 1,
                                      fontWeight: normal),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    children: [
                                      FittedBox(
                                        child: Text(
                                          "${UserSessionManager.getCurrencySymbol()} ${cubit.listOfWish?[index].salePrice.toString()}",
                                          // overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.rubik(
                                            color: redE74C3CColor,
                                            textStyle: const TextStyle(
                                                fontSize: mediumFont,
                                                fontWeight: medium),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      showAmount(
                                              cubit.listOfWish?[index]
                                                      .mrpPrice ??
                                                  0.0,
                                              cubit.listOfWish?[index]
                                                      .salePrice ??
                                                  0.0)
                                          ? FittedBox(
                                              child: Text.rich(
                                              TextSpan(
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text:
                                                        "${UserSessionManager.getCurrencySymbol()} ${cubit.listOfWish?[index].mrpPrice.toString()}",
                                                    style: const TextStyle(
                                                      fontSize: mediumFont,
                                                      color: Colors.grey,
                                                      decoration: TextDecoration
                                                          .lineThrough,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ))
                                          : Container()
                                    ],
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Builder(builder: (BuildContext context) {
                                return InkWell(
                                  onTap: () {
                                    cubit.removeWishList(
                                      userId: int.tryParse(
                                          UserSessionManager.getUserId()),
                                      productId:
                                          cubit.listOfWish?[index].productId,
                                      index: cubit.listOfWish?[index].productId,
                                    );
                                  },
                                  child: const Icon(
                                    Icons.delete,
                                    color: redE74C3CColor,
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
        },
      ),
    );
  }

  bool showAmount(double mrp, double sale) {
    return mrp > sale;
  }
}
