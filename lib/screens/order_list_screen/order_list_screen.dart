import 'package:egmfoundation/screens/order_list_screen/order_list_cubit.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../utils/common_loader.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({super.key});

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<OrderListCubit>().getOrders(1);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrderListCubit>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, val) {
        if (!didPop) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RouterName.landingScreen,
                (route) => false,
          );
        }
      },
      child: Scaffold(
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
        body: BlocBuilder<OrderListCubit, OrderListState>(
          builder: (context, state) {
            if (state is OrderListLoading) {
              return const CommonLoader();
            } else if (cubit.orderList?.isEmpty ?? false) {
              return noDataFoundView(context);
            }

            return ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: cubit.orderList?.length ?? 0,
              itemBuilder: (BuildContext context, int index) {
                return Card(
                  color: whiteFFFFFFColor,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(12),
                              topLeft: Radius.circular(12)),
                          color: cubit.orderList?[index].orderStatusName ==
                                  "InProgress"
                              ? Colors.orange
                              : cubit.orderList?[index].orderStatusName ==
                                      "Success"
                                  ? Colors.green
                                  : Colors.red,
                        ),
                        child: Row(
                          children: [
                            CustomText(
                              text: LangStrings.statusLbl(context),
                              size: mediumFont,
                              fontWeight: medium,
                              clr: whiteFFFFFFColor,
                            ),
                            const Spacer(),
                            CustomText(
                              text:
                                  cubit.orderList?[index].orderStatusName ?? "",
                              size: mediumFont,
                              fontWeight: medium,
                              clr: whiteFFFFFFColor,
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            commonRow(
                                label: LangStrings.ordNoLbl(context),
                                name:
                                    cubit.orderList?[index].orderNumber ?? ""),
                            const SizedBox(
                              height: 5,
                            ),
                            commonRow(
                                label: LangStrings.dateLbl(context),
                                name: dateAndTime(cubit.orderList?[index].orderDate ?? "")),
                            const SizedBox(
                              height: 5,
                            ),
                            commonRow(
                                label: LangStrings.typLbl(context),
                                name: cubit.orderList?[index].orderTypeName ??
                                    ""),
                            const SizedBox(
                              height: 5,
                            ),
                            commonRow(
                                label: LangStrings.paymentMethodLbl(context),
                                name:
                                    cubit.orderList?[index].paymentName ?? ""),
                            const SizedBox(
                              height: 5,
                            ),
                            commonRow(
                              label: LangStrings.priceLbl(context),
                              name: getAmount(
                                  "${cubit.orderList?[index].totalOrderPrice ?? 0}"),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Row(
                              children: [
                                CustomText(
                                  text:
                                      "${LangStrings.ordDetailLbl(context)} : ",
                                  size: mediumFont,
                                  fontWeight: medium,
                                  clr: black000000Color,
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(context,
                                        RouterName.orderListDetailScreen,
                                        arguments:
                                            cubit.orderList?[index].orderId);
                                  },
                                  child: Container(
                                    width: 60,
                                    height: 23,
                                    decoration: const BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(5))),
                                    child: Center(
                                      child: CustomText(
                                        text: LangStrings.viewOnlyLbl(context),
                                        size: smallFont,
                                        fontWeight: medium,
                                        clr: whiteFFFFFFColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Row commonRow({String? label, String? name}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: "$label : ",
          size: mediumFont,
          fontWeight: medium,
          clr: black000000Color,
        ),
        Expanded(
          child: CustomText(
            text: name ?? "",
            size: mediumFont,
            fontWeight: medium,
            clr: orangeFEBB22Color,
          ),
        ),
      ],
    );
  }
}
