import 'package:egmfoundation/screens/home_screen/home_cubit.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../constants/constant_color.dart';
import '../../../constants/font_weight.dart';
import '../../../models/response/product_response_model.dart';
import '../../../network/constants.dart';
import '../../../utils/common_extension.dart';

class BestSellingProduct extends StatefulWidget {
  final String? title;
  final String? subTitle;
  final Function callBack;
  final Function(ProductList) selectedProduct;
  const BestSellingProduct(
      {Key? key, this.title, this.subTitle, required this.callBack,
        required this.selectedProduct})
      : super(key: key);

  @override
  State<BestSellingProduct> createState() => _BestSellingProductState();
}

class _BestSellingProductState extends State<BestSellingProduct> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi(){
    context.read<HomeCubit>().getProducts("IsBestSeller", "1");
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state){
        if(state is HomeOnChangeLanguage){
          initialApi();
        }
      },
      builder: (context, state) {
        return Visibility(
          visible: cubit.productList?.isEmpty ?? false ? false : true,
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 10),
            child: Column(
              children: [
                commonRow(
                    leftName: widget.title,
                    rightName: widget.subTitle,
                    callBack: widget.callBack),
                const SizedBox(
                  height: 15,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.25,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cubit.productList?.length ?? 0,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                          onTap: () {
                            widget.selectedProduct(cubit.productList![index]);
                          },
                          child:
                          Card(
                            color: whiteFFFFFFColor,
                            child: Container(
                              height: MediaQuery.of(context).size.height * 0.25,
                              width: MediaQuery.of(context).size.width * 0.25,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),color: whiteFFFFFFColor
                              ),
                              child: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: buildImageStack(context, "${Constants.baseUrl}"
                                          "${cubit.productList?[index].mediaPath}"
                                          "${cubit.productList?[index].mediaUniqueName}", (){
                                            widget.selectedProduct(cubit.productList![index]);
                                          }),
                                        ),
                                        const SizedBox(height: 5),
                                        buildItemName("${cubit.productList?[index].productName}",),
                                        const SizedBox(height: 5),
                                        _buildPriceAndRating(
                                          getAmount("${cubit.productList?[index].salePrice ?? 0.0}") ?? "0"),
                                      ],
                                    ),
                                  ),
                                  Align(
                                      alignment: Alignment.topRight,
                                      child: IconButton(
                                        icon: cubit.productList?[index].isAddedInWishList == true ?
                                        const Icon(
                                          Icons.favorite,
                                          color: Colors.red) : const Icon(
                                          Icons.favorite_border,
                                          color: Colors.red),
                                        onPressed: (){
                                          cubit.addWishList(
                                            userId: int.tryParse(UserSessionManager.getUserId()),
                                            productId: cubit.productList?[index].productId,
                                            isAddToFav: cubit.productList?[index].isAddedInWishList,
                                            index: index,
                                          );
                                        },
                                      )
                                  )
                                ],
                              ),
                            ),
                          )
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  Widget _buildPriceAndRating(String amount) {
    return Text(
      amount,
      style: GoogleFonts.rubik(
        textStyle: const TextStyle(
            fontSize: largeMediumFont, fontWeight: medium, color: redEB5757Color),
      ),
    );
  }
}
