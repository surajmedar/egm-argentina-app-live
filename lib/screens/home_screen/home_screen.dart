import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/screens/home_screen/home_cubit.dart';
import 'package:egmfoundation/screens/home_screen/widgets/banner_widget.dart';
import 'package:egmfoundation/screens/home_screen/widgets/best_seller_view.dart';
import 'package:egmfoundation/screens/home_screen/widgets/blog_widget.dart';
import 'package:egmfoundation/screens/home_screen/widgets/custom_home_screen_card.dart';
import 'package:egmfoundation/screens/home_screen/widgets/custom_home_screen_second_card.dart';
import 'package:egmfoundation/screens/home_screen/widgets/new_arrival_products.dart';
import 'package:egmfoundation/screens/home_screen/widgets/top_category_view.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/response/product_response_model.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import 'data/product_types.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(
          callBack: () {
            cubit.onChangeLanguage();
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
      body: Padding(
          padding: const EdgeInsets.only(top: 8.0, left: 12, right: 12),
          child: Column(
            children: [
              TextField(
                style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                  fontWeight: normal,
                  fontSize: smallFont,
                )),
                onTap: () {
                  Navigator.pushNamed(context, RouterName.searchProductScreen);
                },
                readOnly: true,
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
                    )),
                    prefixIcon: const Icon(Icons.search)),
              ),
              const SizedBox(
                height: 7,
              ),
              Expanded(
                child: Scrollbar(
                  thumbVisibility: true,
                  trackVisibility: true,
                  thickness: 3,
                  scrollbarOrientation: ScrollbarOrientation.left,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const BannerWidget(),
                        const SizedBox(
                          height: 15,
                        ),
                        TopCategoryView(
                          title: LangStrings.topCatLbl(context),
                          subTitle: LangStrings.viewLbl(context),
                          callBack: () {
                            Navigator.pushNamed(
                                context, RouterName.allStoreScreen);
                          },
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        CustomCard(
                          imagePath: CommonImage.childrenImg,
                          text: LangStrings.homeContentTxt(context),
                        ),
                        BestSellingProduct(
                          title: LangStrings.bestSelLbl(context),
                          subTitle: LangStrings.viewLbl(context),
                          callBack: () {
                            Navigator.pushNamed(
                                context, RouterName.allProductScreen,
                                arguments: ProductTypes(
                                    title: LangStrings.bestSelLbl(context),
                                    category: "IsBestSeller",
                                    catId: "1"));
                          },
                          selectedProduct: (ProductList product) {
                            Navigator.pushNamed(
                                context, RouterName.orderDetailScreen,
                                arguments: ProductDetailsData(
                                  productId: product.productId ?? 0,
                                  mediaPath: product.mediaPath ?? "",
                                  mediaUniqueName: product.mediaUniqueName ?? "",
                                )
                            );
                          },
                        ),
                        NewArrivalProduct(
                          title: LangStrings.newArrLbl(context),
                          subTitle: LangStrings.viewLbl(context),
                          callBack: () {
                            Navigator.pushNamed(
                                context, RouterName.allProductScreen,
                                arguments: ProductTypes(
                                    title: LangStrings.newArrLbl(context),
                                    category: "IsNewArrival",
                                    catId: "1"));
                          },
                          selectedProduct: (ProductList product) {
                            Navigator.pushNamed(
                                context, RouterName.orderDetailScreen,
                                arguments: ProductDetailsData(
                                  productId: product.productId ?? 0,
                                  mediaPath: product.mediaPath ?? "",
                                  mediaUniqueName: product.mediaUniqueName ?? "",
                                )
                            );
                          },
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        CustomSecondCard(
                          imagePath: CommonImage.handShakeImg,
                          text: LangStrings.homeContextTxt1(context),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(
                                      left: 8, right: 10, bottom: 10),
                                  child: Text(
                                    LangStrings.blogLbl(context),
                                    style: GoogleFonts.rubik(
                                      textStyle: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: extraLargeFont,
                                      ),
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, RouterName.allBlogScreen);
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        left: 8, right: 10, bottom: 10),
                                    child: Text(
                                      LangStrings.viewLbl(context),
                                      style: GoogleFonts.rubik(
                                        textStyle: const TextStyle(
                                          color: orangeFEBB22Color,
                                          fontWeight: semiBold,
                                          fontSize: mediumFont,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const BlogWidget(),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }
}
