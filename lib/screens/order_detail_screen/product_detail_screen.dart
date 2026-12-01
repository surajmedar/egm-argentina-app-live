import 'dart:async';
import 'package:egmfoundation/gen/assets.gen.dart';
import 'package:egmfoundation/utils/common_loader.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notification_center/notification_center.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';
import '../../models/response/product_response_model.dart';
import '../../network/constants.dart';
import '../../utils/common_extension.dart';
import '../../utils/user_session_manager.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'package:egmfoundation/common_widgets/common_widgets.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/models/request/digital_product_request_model.dart';
import 'package:egmfoundation/screens/order_detail_screen/product_details_cubit.dart';
import 'package:egmfoundation/screens/widgets/button_widget.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  final String mediaPath;
  final String mediaUniqueName;

  const ProductDetailScreen(
      {super.key,
      required this.productId,
      required this.mediaPath, required this.mediaUniqueName});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    initialApi();
  }

  initialApi() async {
    context
        .read<ProductDetailsCubit>()
        .getProductDetails("${widget.productId}");
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>();
    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: const CommonDrawer(),
      body: Padding(
        padding: const EdgeInsets.only(top: 8.0, left: 8, right: 8),
        child: Scrollbar(
          thumbVisibility: true,
          trackVisibility: true,
          thickness: 3,
          scrollbarOrientation: ScrollbarOrientation.left,
          child: SingleChildScrollView(
            child: BlocConsumer<ProductDetailsCubit, ProductDetailsState>(
              listener: (context, state) => _handleStateChange(context, state),
              builder: (context, state) =>
                  _buildBodyContent(cubit, context, state),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: productDetailBottomView(cubit, context),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: whiteFFFFFFColor,
      automaticallyImplyLeading: false,
      toolbarHeight: 70,
      elevation: 0.0,
      flexibleSpace: AllAppBar(
        callBack: () {
          initialApi();
        },
      ),
      leading: _buildDrawerButton(context),
    );
  }

  Widget _buildDrawerButton(BuildContext context) {
    return Builder(
      builder: (context) => InkWell(
        onTap: () => Scaffold.of(context).openDrawer(),
        child: Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: Image.asset(
             Assets.images.pngs.menuBar.path,
            height: 30,
          ),
        ),
      ),
    );
  }

  void _handleStateChange(BuildContext context, ProductDetailsState state) {
    if (state is ProductDetailsSuccess) {
      NotificationCenter().notify('updateCounter', data: 1);
      CommonLoading.showSnackBar(
          context, state.message ?? "", SnackBarTypes.success);
      Navigator.pushNamed(context, RouterName.cartScreen);
    } else if (state is ProductDetailsFailure) {
      CommonLoading.showSnackBar(
          context, state.message ?? "", SnackBarTypes.failure);
    } else if (state is WishListAdd) {
      CommonLoading.showSnackBar(
          context, LangStrings.wishAddLbl(context), SnackBarTypes.success);
    } else if (state is WishListRemove) {
      CommonLoading.showSnackBar(
          context, LangStrings.wishRemoveLbl(context), SnackBarTypes.failure);
    } else if (state is ProductDetailsOrderSuccess) {
      CommonLoading.showSnackBar(context, LangStrings.orderPurchSccLbl(context),
          SnackBarTypes.success);
      Navigator.popAndPushNamed(context, RouterName.orderListScreen);
    }
  }

  Widget _buildBodyContent(ProductDetailsCubit cubit, BuildContext context,
      ProductDetailsState state) {
    if (state is ProductDetailsLoading) {
      return const CommonLoader();
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductImageCard(cubit),
          const SizedBox(height: 10),
          _buildProductMediaList(cubit),
          const SizedBox(height: 10),
          _buildProductTitleAndWishlist(cubit),
          const SizedBox(height: 10),
          _buildPriceAndAddToCart(cubit),
          const SizedBox(height: 7),
          _buildExpandableSection(
            context,
            label: LangStrings.overviewLbl(context),
            isExpanded: cubit.isExpand,
            onTap: cubit.expandFunction,
            content: CustomText(
              text: cubit.productModel?.longDescription ?? "",
              size: extraSmallFont,
              clr: lightGrey71717AColor,
              fontWeight: normal,
              textAlign: TextAlign.start,
            ),
          ),
          const SizedBox(height: 7),
          _buildReviewSection(cubit, context),
          const SizedBox(height: 7),
          _buildSimilarProductsSection(cubit, context),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildProductImageCard(ProductDetailsCubit cubit) {
    return Card(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.35,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: () {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (ctx) => PopScope(
                  canPop: false,
                  child: alertDialogOfImage(
                      "${Constants.baseUrl}${widget.mediaPath}${widget.mediaUniqueName}",
                      context),
                ),
              );
            },
            child: assetImage(
              imgPath: (cubit.productImage?.isEmpty ?? false)
                  ? "${Constants.baseUrl}${widget.mediaPath}${widget.mediaUniqueName}"
                  : cubit.productImage,
              height: 30,
              width: 30,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductMediaList(ProductDetailsCubit cubit) {
    if (cubit.mediaList?.isEmpty ?? true) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 100,
      width: double.infinity,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cubit.mediaList?.length,
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: () {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (ctx) => PopScope(
                  canPop: false,
                  child: alertDialogOfImage(
                      "${Constants.baseUrl}${cubit.mediaList?[index].mediaPath}${cubit.mediaList?[index].mediaUniqueName}",
                      context),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Material(
                elevation: 2,
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: orangeFEBB22Color),
                  ),
                  child: assetImage(
                    imgPath:
                        "${Constants.baseUrl}${cubit.mediaList?[index].mediaPath}${cubit.mediaList?[index].mediaUniqueName}",
                    height: 30,
                    width: 30,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductTitleAndWishlist(ProductDetailsCubit cubit) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: RichText(
            text: TextSpan(
              text: cubit.productModel?.productName ?? "",
              style: GoogleFonts.rubik(
                  fontSize: largeFont, fontWeight: medium, color: Colors.black),
            ),
          ),
        ),
        InkWell(
          onTap: () => _handleWishlistTap(cubit),
          child: Icon(
            cubit.productModel?.isAddedInWishList == true
                ? Icons.favorite
                : Icons.favorite_border,
            color: cubit.productModel?.isAddedInWishList == true
                ? Colors.red
                : null,
          ),
        ),
      ],
    );
  }

  Future<void> _handleWishlistTap(ProductDetailsCubit cubit) async {
    await cubit.addProductToWishList(
      userId: int.tryParse(UserSessionManager.getUserId()),
      productId: cubit.productModel?.productId,
      isAddToFav: cubit.productModel?.isAddedInWishList ?? false,
    );
    cubit.getProductDetails("${widget.productId}");
  }

  Widget _buildPriceAndAddToCart(ProductDetailsCubit cubit) {
    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      builder: (context, state) {
        return Row(
          children: [
            CustomText(
              text: cubit.productModel?.salePrice == null
                  ? "0.0"
                  : "${UserSessionManager.getCurrencySymbol()} ${cubit.productModel?.salePrice.toString()}",
              size: mediumFont,
              clr: redE74C3CColor,
              fontWeight: semiBold,
            ),
            const SizedBox(width: 10),
            if (compareVal(cubit.productModel?.salePrice ?? 0.0,
                cubit.productModel?.mrpPrice ?? 0.0))
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text:
                          "${UserSessionManager.getCurrencySymbol()} ${cubit.productModel?.mrpPrice.toString()}",
                      style: const TextStyle(
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: Text(
                "(${LangStrings.inclusiveOfAllTexesLbl(context)})",
                style: const TextStyle(
                    color: Colors.grey,
                    fontSize: extraSmallFont,
                    fontWeight: normal,
                    fontStyle: FontStyle.italic),
              ),
            ),
            _buildAddToCardView(cubit),
          ],
        );
      },
    );
  }

  Widget _buildExpandableSection(
    BuildContext context, {
    required String label,
    required bool isExpanded,
    required VoidCallback onTap,
    required Widget content,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            color: whiteFFFFFFColor,
            padding: const EdgeInsets.all(7),
            child: Row(
              children: [
                CustomText(
                  text: label,
                  size: mediumFont,
                  clr: greys6F6F6FColor,
                  fontWeight: bold,
                  textAlign: TextAlign.start,
                ),
                const Spacer(),
                Icon(isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    color: greys6F6F6FColor),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Container(
              color: whiteFFFFFFColor,
              width: double.infinity,
              padding: const EdgeInsets.all(7),
              child: content),
      ],
    );
  }

  Widget _buildReviewSection(ProductDetailsCubit cubit, BuildContext context) {
    return _buildExpandableSection(
      context,
      label: LangStrings.reviewLbl(context),
      isExpanded: cubit.reviewExpand,
      onTap: cubit.reviewExpandFunction,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: cubit.isReView(),
            child: Column(
              children: [
                CustomText(
                  text: LangStrings.ratingLbl(context),
                  size: smallFont,
                  clr: black000000Color,
                  fontWeight: semiBold,
                  textAlign: TextAlign.start,
                ),
                const SizedBox(height: 7),
                _buildRatingBar(cubit),
                const SizedBox(height: 7),
                _buildReviewTextField(cubit, context),
                const SizedBox(height: 7),
                _buildSubmitButton(cubit, context),
                const SizedBox(height: 7),
              ],
            ),
          ),
          _reviewListView(cubit),
        ],
      ),
    );
  }

  Widget _buildRatingBar(ProductDetailsCubit cubit) {
    return RatingBar.builder(
      itemSize: doubleExtraLargeFont,
      initialRating: 0,
      minRating: 0,
      direction: Axis.horizontal,
      allowHalfRating: true,
      itemCount: 5,
      itemBuilder: (context, _) => const Icon(Icons.star, color: Colors.amber),
      onRatingUpdate: (rating) => cubit.customRating = rating,
    );
  }

  Widget _buildReviewTextField(
      ProductDetailsCubit cubit, BuildContext context) {
    return TextField(
      minLines: 4,
      maxLines: 10,
      controller: cubit.reviewController,
      decoration: InputDecoration(
        hintText: '${LangStrings.enterComLbl(context)}...',
        hintStyle: const TextStyle(color: greys9E9E9EColor),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: lightGreyBFBFBFColor),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: lightGreyBFBFBFColor),
        ),
      ),
      style: Theme.of(context).textTheme.bodyMedium,
    );
  }

  Widget _buildSubmitButton(ProductDetailsCubit cubit, BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: InkWell(
        onTap: () => _handleReviewSubmit(cubit, context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          decoration: const BoxDecoration(color: Colors.orange),
          child: cubit.state is ProductDetailsLoading
              ? const SizedBox(
                  height: 10,
                  width: 10,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2),
                )
              : CustomText(
                  text: LangStrings.submitLbl(context),
                  size: smallFont,
                  clr: whiteFFFFFFColor,
                  fontWeight: medium),
        ),
      ),
    );
  }

  void _handleReviewSubmit(ProductDetailsCubit cubit, BuildContext context) {
    if (cubit.customRating == 0.0) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(LangStrings.rateRevLbl(context))));
    } else if (cubit.reviewController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(LangStrings.enterComLbl(context))));
    } else {
        cubit
            .submitReview(
          reviewId: 0,
          productId: cubit.productModel?.productId,
          customerRating: cubit.customRating,
          comments: cubit.reviewController.text,
          isApproved: cubit.productModel?.isActive,
        )
            .then((_) =>
            cubit.getReview("${widget.productId}"));

      cubit.reviewController.clear();
    }
  }

  Widget _buildSimilarProductsSection(
      ProductDetailsCubit cubit, BuildContext context) {
    return _buildExpandableSection(
      context,
      label: LangStrings.simProLbl(context),
      isExpanded: cubit.similarProduct,
      onTap: cubit.similarProductFunction,
      content: _buildSimilarProductView(cubit),
    );
  }

  Visibility _buildAddToCardView(ProductDetailsCubit cubit) {
    if (cubit.productModel?.productTypeId != 2 &&
        cubit.productModel?.productTypeId != null) {
      return Visibility(
        visible: true,
        child: Row(
          children: [
            _buildQuantityButton("-", cubit.minusFun),
            const SizedBox(width: 10),
            _buildQuantityDisplay(cubit.intValue),
            const SizedBox(width: 10),
            _buildQuantityButton("+", cubit.addFun),
          ],
        ),
      );
    }
    return const Visibility(visible: false, child: SizedBox.shrink());
  }

  Widget _buildQuantityButton(String label, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: orangeFEBB22Color,
        ),
        child: CustomText(
          text: label,
          size: extraLargeFont,
          clr: whiteFFFFFFColor,
          fontWeight: semiBold,
        ),
      ),
    );
  }

  Widget _buildQuantityDisplay(int value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: orangeFEBB22Color,
        borderRadius: BorderRadius.circular(5),
      ),
      child: CustomText(
        text: "$value",
        size: largeMediumFont,
        clr: whiteFFFFFFColor,
        fontWeight: semiBold,
      ),
    );
  }

  Visibility _buildSimilarProductView(ProductDetailsCubit cubit) {
    if (!cubit.similarProduct) {
      return const Visibility(visible: false, child: SizedBox.shrink());
    }

    return Visibility(
      visible: true,
      child: _buildProductListView(cubit),
    );
  }

  Widget _buildProductListView(ProductDetailsCubit cubit) {
    if (cubit.productList?.isEmpty ?? true) {
      return Container(
        padding: const EdgeInsets.all(20.0),
        color: whiteFFFFFFColor,
        child: Center(
          child: CustomText(
            text: LangStrings.similarNotFoundLbl(context),
            size: mediumFont,
            clr: greys6F6F6FColor,
            fontWeight: bold,
            textAlign: TextAlign.start,
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cubit.productList?.length ?? 0,
      itemBuilder: (context, index) {
        final proList = cubit.productList?[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, RouterName.orderDetailScreen,
                  arguments: ProductDetailsData(
                    productId: proList?.productId ?? 0,
                    mediaPath: proList?.mediaPath ?? "",
                    mediaUniqueName: proList?.mediaUniqueName ?? "",
                  )
              );
            },
              child: _buildProductItem(proList)
          ),
        );
      },
    );
  }

  Widget _buildProductItem(ProductList? product) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 50,
          width: 50,
          child: assetImage(
            imgPath:
                "${Constants.baseUrl}${product?.mediaPath}${product?.mediaUniqueName}",
            height: 30,
            width: 30,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: CustomText(
            text: product?.productName ?? "",
            size: mediumFont,
            clr: greys777777Color,
            fontWeight: bold,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }

  ListView _reviewListView(ProductDetailsCubit cubit) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cubit.reviewList?.length,
      itemBuilder: (BuildContext context, int index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: cubit.reviewList?[index].customerName ?? "",
              size: mediumFont,
              clr: black000000Color,
              fontWeight: semiBold,
              textAlign: TextAlign.start,
            ),
            Row(
              children: List.generate(5, (iconIndex) {
                return Icon(
                  Icons.star,
                  size: mediumFont,
                  color: iconIndex <
                          (cubit.reviewList?[index].customerRating?.toInt() ??
                              0)
                      ? Colors.yellow
                      : Colors.black54,
                );
              }),
            ),
            CustomText(
              text: cubit.reviewList?[index].comments ?? "",
              size: extraSmallFont,
              clr: black000000Color,
              fontWeight: semiBold,
              textAlign: TextAlign.start,
            ),
          ],
        );
      },
    );
  }

  Container productDetailBottomView(
      ProductDetailsCubit cubit, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      color: whiteFFFFFFColor,
      child: SafeArea(
        child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) {
            final isLoading = state is ProductAddToCartLoading;
            final salePrice = cubit.productModel?.salePrice ?? 0;
            final totalPrice = calculateVal(salePrice, cubit.intValue);
            final currencySymbol = UserSessionManager.getCurrencySymbol();
            return Row(
              children: [
                CustomText(
                  text: "$currencySymbol $totalPrice",
                  size: mediumFont,
                  clr: orangeFEBB22Color,
                  fontWeight: semiBold,
                ),
                const Spacer(),
                ButtonWidget(
                  isLoading: isLoading,
                  text: _getButtonText(cubit),
                  containerColor: orangeFEBB22Color,
                  fun: () => _handleButtonAction(context, cubit),
                  width: 140,
                  height: 40,
                )
              ],
            );
          },
        ),
      ),
    );
  }

  String _getButtonText(ProductDetailsCubit cubit) {
    final product = cubit.productModel;
    if (product?.productTypeId == 1) {
      return LangStrings.adCartLbl(context);
    }
    if (product?.isProductPurchased == true && product?.productTypeId == 2) {
      return LangStrings.alreadyLbl(context);
    }
    return LangStrings.purchaseLbl(context);
  }

  void _handleButtonAction(BuildContext context, ProductDetailsCubit cubit) {
    final product = cubit.productModel;

    if (product?.productTypeId == 1) {
      cubit.getAddToCart(context, product?.productId.toString() ?? "");
    } else if (product?.isProductPurchased == true &&
        product?.productTypeId == 2) {
      Navigator.pushNamed(context, RouterName.orderListScreen);
    } else {
      cubit.saveDigitalProductInAppPurchase(
        productIds: [product?.productCode?.toString().toLowerCase() ?? ""],
        digitalProduct: DigitalProductListJson(
          productId: product?.productId,
          unitId: 1,
          quantity: 1,
          mrpPrice: product?.mrpPrice ?? 0.0,
          salePrice: product?.salePrice,
          discountPrice: 0,
          taxPrice: 0,
          productPrice: product?.mrpPrice?.round(),
          shippingPrice: 0,
          totalPrice: product?.mrpPrice?.round(),
          dataProcess: 2,
        ),
        totalMrpProductPrice: product?.mrpPrice,
        totalSalesProductPrice: product?.salePrice,
        totalProductPrice: product?.mrpPrice,
        totalOrderPrice: product?.mrpPrice,
      );
    }
  }
}
