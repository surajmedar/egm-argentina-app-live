import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';
import '../../network/constants.dart';
import '../order_list_detail_screen/order_detail_list_cubit.dart';
import '../widgets/custom_text.dart';

class OrderSuccessScreen extends StatefulWidget {
  final String? successId;
  const OrderSuccessScreen({super.key, this.successId});

  @override
  State<OrderSuccessScreen> createState() => _OrderSuccessScreenState();
}

class _OrderSuccessScreenState extends State<OrderSuccessScreen> {
  @override
  void initState() {
    context.read<OrderDetailListCubit>().getOrderDetailList(int.tryParse(widget.successId.toString()));
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrderDetailListCubit>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("assets/images/success_gif.gif"),
             CustomText(
                text: LangStrings.ordPlaceLbl(context),
                size: largeMediumFont,
                clr: orangeFEBB22Color,
                fontWeight: bold),
            BlocBuilder<OrderDetailListCubit, OrderDetailListState>(
              builder: (context, state) {
                return  ListView.separated(
                  separatorBuilder: (context, index) => const SizedBox(height: 10,),
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
                  itemCount: cubit.orderDetail?.productMappingList?.length ?? 0,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: orangeFEBB22Color)
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                              height: 80,
                              width: 90,
                              fit: BoxFit.fill,
                              "${Constants.baseUrl}${cubit.orderDetail?.productMappingList?[index].productImage}" == "" ? ""
                          : "${Constants.baseUrl}${cubit.orderDetail?.productMappingList?[index].productImage}"
                          ),
                          const SizedBox(width: 10,),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  text: cubit.orderDetail?.productMappingList?[index].categoryName ?? "",
                                  size: mediumFont,
                                  fontWeight: bold,
                                  clr: grey585858Color,
                                ),
                                CustomText(
                                  text: cubit.orderDetail?.productMappingList?[index].productName ?? "",
                                  size: smallFont,
                                  fontWeight: medium,
                                  clr: grey585858Color,
                                ),
                                const SizedBox(height: 10,),
                                CustomText(
                                  text: cubit.orderDetail?.productMappingList?[index].totalPrice.toString() ?? "",
                                  size: smallFont,
                                  fontWeight: medium,
                                  clr: redE74C3CColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
      bottomNavigationBar: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              Navigator.popAndPushNamed(
                  context, RouterName.navigationScreen, arguments: 0);
            },
            child: SafeArea(
              child: Container(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                margin: const EdgeInsets.only(left: 10, bottom: 5),
                width: 150,
                height: 40,
                decoration: BoxDecoration(
                  color: lightGreyBFBFBFColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    LangStrings.backHomLbl(context),
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontWeight: bold,
                        fontSize: mediumFont,
                        color: whiteFFFFFFColor,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // const Spacer(),
          InkWell(
            onTap: () {
              Navigator.popAndPushNamed(context, RouterName.orderListScreen);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10, bottom: 5),
              width: 150,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  LangStrings.procLbl(context),
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontWeight: bold,
                      fontSize: mediumFont,
                      color: whiteFFFFFFColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
