import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/order_list_detail_screen/ui/order_receipt_view.dart';
import 'package:egmfoundation/utils/manage_permission_handler.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'order_detail_list_cubit.dart';

class OrderListDetailScreen extends StatefulWidget {
  final int? orderId;

  const OrderListDetailScreen({super.key, this.orderId});

  @override
  State<OrderListDetailScreen> createState() => _OrderListDetailScreenState();
}

class _OrderListDetailScreenState extends State<OrderListDetailScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<OrderDetailListCubit>().getOrderDetailList(widget.orderId);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrderDetailListCubit>();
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
          builder:
              (context) => InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Image.asset(CommonImage.drawerImage, height: 30),
                ),
              ),
        ),
      ),
      drawer: const CommonDrawer(),
      body: BlocConsumer<OrderDetailListCubit, OrderDetailListState>(
        listener: (context, state) {
          // if(state is OrderDetailListError){
          //     CommonLoading.showSnackBar(
          //       context, state.message ?? "", SnackBarTypes.failure);
          // }
        },
        builder: (context, state) {
          if (state is OrderDetailListLoading) {
            return const Center(
              child: CircularProgressIndicator(color: orangeFEBB22Color),
            );
          }
          final orderDetail = cubit.orderDetail;
          return Padding(
            padding: const EdgeInsets.fromLTRB(15.0, 5, 15, 0),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.left,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      MaterialButton(
                        color: Colors.blueAccent,
                        onPressed: () {
                          ManagePermissionHandler.requestStoragePermission()
                              .then((val) async {
                                if (val) {
                                  if (context.mounted) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => OrderReceiptView(
                                              orderDetail: orderDetail!,
                                              billingAddressModel:
                                                  cubit.billingAddressModel,
                                              shippingAddressModel:
                                                  cubit.shippingAddressModel,
                                            ),
                                      ),
                                    );
                                  }
                                } else {
                                  if (context.mounted) {
                                    CommonLoading.showSnackBar(
                                      context,
                                      LangStrings.allowStoragePermission(
                                          context),
                                      SnackBarTypes.failure,
                                    );
                                  }
                                }
                              });
                        },
                        child: CustomText(
                          text: LangStrings.printLbl(context),
                          size: largeMediumFont,
                          clr: Colors.white,
                          fontWeight: bold,
                        ),
                      ),
                    ],
                  ),
                  Card(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: whiteFFFFFFColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: "${LangStrings.namePlHolder(context)} : ",
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: semiBold,
                              ),
                              Flexible(
                                child: CustomText(
                                  text: orderDetail?.customerName ?? "",
                                  size: mediumFont,
                                  clr: orangeFEBB22Color,
                                  fontWeight: normal,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: "${LangStrings.ordNoLbl(context)} : ",
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: semiBold,
                              ),
                              Flexible(
                                child: CustomText(
                                  text: orderDetail?.orderNumber ?? "",
                                  size: mediumFont,
                                  clr: orangeFEBB22Color,
                                  fontWeight: normal,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              CustomText(
                                text: "${LangStrings.priceLbl(context)} : ",
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: semiBold,
                              ),
                              CustomText(
                                text:
                                    "${UserSessionManager.getCurrencySymbol()} ${orderDetail?.totalOrderPrice.toString()}",
                                size: mediumFont,
                                clr: redE74C3CColor,
                                fontWeight: semiBold,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ListView.separated(
                            separatorBuilder:
                                (context, index) => const SizedBox(height: 10),
                            shrinkWrap: true,
                            itemCount:
                                orderDetail?.productMappingList?.length ?? 0,
                            itemBuilder: (BuildContext context, int index) {
                              final orderListValue =
                                  orderDetail?.productMappingList?[index];
                              return Container(
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                  color: whiteFFFFFFColor,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: orangeFEBB22Color),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Card(
                                      child: Image.network(
                                        height: 80,
                                        width: 80,
                                        fit: BoxFit.fill,
                                        "${Constants.baseUrl}${orderListValue?.productImage}",
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomText(
                                            text:
                                                orderListValue?.categoryName ??
                                                "",
                                            size: mediumFont,
                                            fontWeight: bold,
                                            clr: grey585858Color,
                                          ),
                                          CustomText(
                                            text:
                                                orderListValue?.productName ??
                                                "",
                                            size: smallFont,
                                            fontWeight: medium,
                                            clr: grey585858Color,
                                          ),
                                          const SizedBox(height: 10),
                                          CustomText(
                                            text:
                                                "${UserSessionManager.getCurrencySymbol()} ${orderListValue?.totalPrice.toString()}",
                                            size: mediumFont,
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
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
