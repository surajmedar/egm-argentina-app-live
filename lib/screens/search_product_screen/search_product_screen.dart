import 'package:egmfoundation/screens/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../network/constants.dart';
import '../../utils/common_extension.dart';
import '../../utils/router_name.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import 'search_product_cubit.dart';

class SearchProductScreen extends StatefulWidget {
  const SearchProductScreen({Key? key}) : super(key: key);

  @override
  State<SearchProductScreen> createState() => _SearchProductScreenState();
}

class _SearchProductScreenState extends State<SearchProductScreen> {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  bool isSearch = false;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchProductCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(
          callBack: () {},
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  TextField(
                    controller: searchController,
                    focusNode: searchFocusNode,
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontWeight: normal,
                        fontSize: smallFont,
                      ),
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: whiteFFFFFFColor,
                      hintText: "${LangStrings.searchLbl(context)}...",
                      hintStyle: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontWeight: normal,
                          fontSize: smallFont,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0.0, horizontal: 12.0),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: greyWhiteE7DFDFColor,
                        ),
                      ),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(
                          color: greyWhiteE7DFDFColor,
                        ),
                      ),
                      prefixIcon: const Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 7),
                  BlocConsumer<SearchProductCubit, SearchProductState>(
                    listener: (context, state) {
                      if (state is SearchProductLoading) {
                        const Expanded(
                          child: Center(
                            child: CircularProgressIndicator(
                              color: orangeFEBB22Color,
                            ),
                          ),
                        );
                      } else if (state is SearchProductError) {
                        CommonLoading.showSnackBar(context, state.message ?? "",
                            SnackBarTypes.failure);
                      } else if (state is SearchProductEmpty) {
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/no-product.png",
                              height: 100,
                            ),
                            Text(
                              LangStrings.noProdLbl(context),
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  fontWeight: bold,
                                  fontSize: largeMediumFont,
                                  color: black000000Color,
                                ),
                              ),
                            )
                          ],
                        );
                      }
                    },
                    builder: (context, state) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: isSearch == false
                            ? CustomText(
                                text: LangStrings.searchProductLbl(context),
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: semiBold)
                            : (cubit.productList?.isEmpty ?? false)
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/images/no-product.png",
                                          height: 100,
                                        ),
                                        Text(
                                          LangStrings.noProdLbl(context),
                                          style: GoogleFonts.poppins(
                                            textStyle: const TextStyle(
                                              fontWeight: bold,
                                              fontSize: largeMediumFont,
                                              color: black000000Color,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                : Flexible(
                                    child: GridView.builder(
                                      itemCount: cubit.productList?.length,
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 2,
                                              mainAxisSpacing: 5),
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        final product =
                                            cubit.productList?[index];
                                        return InkWell(
                                          onTap: () {
                                            Navigator.pushNamed(
                                              context,
                                              RouterName.orderDetailScreen,
                                                arguments: ProductDetailsData(
                                                  productId: product?.productId ?? 0,
                                                  mediaPath: product?.mediaPath ?? "",
                                                  mediaUniqueName: product?.mediaUniqueName ?? "",
                                                )
                                            );
                                          },
                                          child: Card(
                                            color: whiteFFFFFFColor,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: whiteFFFFFFColor,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    SizedBox(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .width *
                                                              0.5,
                                                      height: 90,
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        child: assetImage(
                                                          imgPath:
                                                              "${Constants.baseUrl}${product?.mediaPath}${product?.mediaUniqueName}",
                                                          height: 30,
                                                          width: 30,
                                                        ),
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    buildItemName(
                                                        product?.productName ??
                                                            "",
                                                        fontSize: smallFont),
                                                    buildItemName(
                                                      getAmount(product
                                                              ?.salePrice
                                                              ?.toString() ??
                                                          ""),
                                                      color: redE74C3CColor,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                      );
                    },
                  ),
                  // Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BlocBuilder<SearchProductCubit, SearchProductState>(
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.all(10),
            child: ButtonWidget(
              isLoading: state is SearchProductLoading,
              text: LangStrings.searchLbl(context),
              containerColor: orangeFEBB22Color,
              fun: () {
                if (searchController.text == "") {
                  CommonLoading.showSnackBar(context,
                      LangStrings.enterNameLbl(context), SnackBarTypes.failure);
                } else {
                  cubit.searchList(searchController.text);
                  isSearch = true;
                }
              },
              width: double.infinity,
              height: 40,
            ),
          );
        },
      ),
    );
  }
}
