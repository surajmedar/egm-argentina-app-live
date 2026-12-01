import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../network/constants.dart';
import '../../utils/common_extension.dart';
import '../../utils/common_loader.dart';
import '../../utils/router_name.dart';
import '../../utils/user_session_manager.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../home_screen/data/product_types.dart';
import 'package:egmfoundation/screens/all_products/all_products_cubit.dart';

class AllProduct extends StatefulWidget {
  final ProductTypes? productTypes;

  const AllProduct({super.key, this.productTypes});

  @override
  State<AllProduct> createState() => _AllProductState();
}

class _AllProductState extends State<AllProduct> {
  @override
  void initState() {
    super.initState();
    initialApi();
  }

  initialApi(){
    context.read<AllProductsCubit>().getProducts(
        widget.productTypes?.category ?? "", widget.productTypes?.catId, false);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AllProductsCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(
          callBack: (){
            initialApi();
            },),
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
      body: BlocBuilder<AllProductsCubit, AllProductsState>(
        builder: (context, state) {
          if (state is AllProductsLoading) {
            return const CommonLoader();
          } else if (cubit.allProductList?.isEmpty ?? false) {
            return noDataFoundView(context);
          }
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.left,
              child: GridView.builder(
                itemCount: cubit.allProductList?.length ?? 0,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, mainAxisSpacing: 8),
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RouterName.orderDetailScreen,
                            arguments: ProductDetailsData(
                                productId: cubit.allProductList?[index].productId ?? 0,
                              mediaPath: cubit.allProductList?[index].mediaPath ?? "",
                              mediaUniqueName: cubit.allProductList?[index].mediaUniqueName ?? "",
                            )
                        );
                      },
                      child: Card(
                        color: whiteFFFFFFColor,
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: buildImageStack(
                                      context,
                                      "${Constants.baseUrl}"
                                          "${cubit.allProductList?[index].mediaPath}"
                                          "${cubit.allProductList?[index].mediaUniqueName}",
                                          () {
                                        Navigator.pushNamed(context, RouterName.orderDetailScreen,
                                            arguments: ProductDetailsData(
                                              productId: cubit.allProductList?[index].productId ?? 0,
                                              mediaPath: cubit.allProductList?[index].mediaPath ?? "",
                                              mediaUniqueName: cubit.allProductList?[index].mediaUniqueName ?? "",
                                            )
                                        );
                                      }),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      buildItemName(
                                        "${cubit.allProductList?[index].productName}",
                                      ),
                                      _buildPriceAndRating(getAmount(
                                          "${cubit.allProductList?[index].salePrice ?? 0.0}") ??
                                          "0"),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  height: 50,
                                 width: 50,
                                 margin: const EdgeInsets.only(top: 8, right: 8),
                                 decoration: const BoxDecoration(
                                   color: Colors.grey,
                                   borderRadius: BorderRadius.all(Radius.circular(25))
                                 ),
                                  child: IconButton(
                                    icon: cubit.allProductList?[index]
                                        .isAddedInWishList ==
                                        true
                                        ? const Icon(Icons.favorite,
                                        color: Colors.red)
                                        : const Icon(Icons.favorite_border,
                                        color: Colors.red),
                                    onPressed: () {
                                      cubit.addWishList(
                                        userId: int.tryParse(
                                            UserSessionManager.getUserId()),
                                        productId: cubit
                                            .allProductList?[index].productId,
                                        isAddToFav: cubit.allProductList?[index]
                                            .isAddedInWishList,
                                      ).then((val) {
                                        cubit.getProducts(
                                            widget.productTypes?.category ?? "",
                                            widget.productTypes?.catId, true);
                                      });
                                    },
                                  ),
                                ),
                            ),
                          ],
                        ),
                      ));
                },
              ),
            ),
          );
        },
      )
    );
  }

  Widget _buildPriceAndRating(String amount) {
    return Text(
      amount,
      style: GoogleFonts.rubik(
        textStyle: const TextStyle(
            fontSize: mediumFont, fontWeight: medium, color: redEB5757Color),
      ),
    );
  }
}
