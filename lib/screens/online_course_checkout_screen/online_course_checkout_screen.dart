import 'package:egmfoundation/models/response/address_detail_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../injection.dart';
import '../../language_provider/language_screen.dart';
import '../../models/request/save_course_request_model.dart';
import '../../models/response/course_detail_response_model.dart';
import '../../utils/common_extension.dart';
import '../../utils/router_name.dart';
import '../address_screen/address_cubit.dart';
import '../cart_screen/cart_list_cubit.dart';
import '../checkout_screen/checkout_cubit.dart';
import '../widgets/custom_text.dart';

class OnlineCourseCheckoutScreen extends StatefulWidget {
  final CourseModel? courseModel;

  const OnlineCourseCheckoutScreen({super.key, this.courseModel});

  @override
  State<OnlineCourseCheckoutScreen> createState() =>
      _OnlineCourseCheckoutScreenState();
}

class _OnlineCourseCheckoutScreenState
    extends State<OnlineCourseCheckoutScreen> {
  String orderNumber = "";
  int _selectedValue = -1;
  int paymentId = 0;

  void showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(
          callBack: () {
            initialApi();
          },
        );
      },
    );
  }

  initialApi() {
    context.read<AddressCubit>().getAddress();
    context.read<CheckoutCubit>().getPayment();
    context.read<CheckoutCubit>().getShip();
  }

  @override
  void initState() {
    initialApi();
    orderNumber = "ROM-${generateRandomString(20)}";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final addressCubit = context.watch<AddressCubit>();
    final checkoutCubit = context.watch<CheckoutCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: Container(
          height: 148,
          color: whiteFFFFFFColor,
          padding: const EdgeInsets.only(left: 18.0, right: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                      color: Colors.white,
                      child: Image.asset("assets/images/app_logo_2.png",
                          height: 50)),
                  const SizedBox(
                    width: 20,
                  ),
                  const Spacer(),
                  InkWell(
                      onTap: () {
                        showLanguageBottomSheet(context);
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
                    padding: const EdgeInsets.all(7),
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(10)
                        // shape: BoxShape.circle
                        ),
                    child: InkWell(
                      onTap: () {
                        Navigator.pushNamed(
                                context, RouterName.addAddressScreen,
                                arguments: AddressModel())
                            .then((val) {
                          addressCubit.getAddress();
                          checkoutCubit.getPayment();
                          checkoutCubit.getShip();
                        });
                      },
                      child: CustomText(
                        text: LangStrings.addAddressLbl(context),
                        size: smallFont,
                        clr: whiteFFFFFFColor,
                        fontWeight: bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: BlocConsumer<CheckoutCubit, CheckoutState>(
            listener: (context, state) {
              if (state is CheckoutPaymentSuccess) {
                orderPlaceDialog(context, false);
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: whiteFFFFFFColor,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(LangStrings.billingAddressLbl(context)),
                        const SizedBox(height: 10),
                        Builder(builder: (context) {
                          return InkWell(
                            onTap: () {
                              checkoutCubit.toggleFun();
                            },
                            child: Container(
                                padding: const EdgeInsets.all(10),
                                margin:
                                    const EdgeInsets.only(left: 10, right: 10),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  border: Border.all(color: orangeFEBB22Color),
                                ),
                                child: Row(
                                  children: [
                                    CustomText(
                                        text: checkoutCubit
                                                .selectedBillingAddress.text ??
                                            LangStrings.billingAddressVali(
                                                context),
                                        size: mediumFont,
                                        clr: black000000Color,
                                        fontWeight: semiBold),
                                    const Spacer(),
                                    const Row(
                                      children: [
                                        Icon(Icons.arrow_drop_down_outlined)
                                      ],
                                    )
                                  ],
                                )),
                          );
                        }),
                        Builder(builder: (context) {
                          return Visibility(
                              visible: checkoutCubit.isOpened,
                              child: SizedBox(
                                child: (addressCubit.addList?.isEmpty ?? false)
                                    ? Container(
                                        width: double.infinity,
                                        height: 40,
                                        margin: const EdgeInsets.only(
                                            left: 10, right: 10, top: 10),
                                        decoration: BoxDecoration(
                                            color: Colors.orange,
                                            borderRadius:
                                                BorderRadius.circular(10)
                                            // shape: BoxShape.circle
                                            ),
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.pushNamed(context,
                                                    RouterName.addAddressScreen,
                                                    arguments: AddressModel())
                                                .then((val) {
                                              addressCubit.getAddress();
                                              checkoutCubit.getPayment();
                                              checkoutCubit.getShip();
                                            });
                                          },
                                          child: Center(
                                            child: CustomText(
                                              text: LangStrings.addAddressLbl(
                                                  context),
                                              size: mediumFont,
                                              clr: whiteFFFFFFColor,
                                              fontWeight: semiBold,
                                            ),
                                          ),
                                        ),
                                      )
                                    : ListView.separated(
                                        shrinkWrap: true,
                                        padding: const EdgeInsets.all(10),
                                        separatorBuilder: (context, index) =>
                                            const SizedBox(
                                          height: 10,
                                        ),
                                        itemCount:
                                            addressCubit.addList?.length ?? 0,
                                        itemBuilder: (context, index) {
                                          return SingleChildScrollView(
                                            child: InkWell(
                                              onTap: () {
                                                checkoutCubit
                                                    .getSelectedBillingAddress(
                                                        addressCubit
                                                            .addList![index]);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color:
                                                            orangeFEBB22Color),
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                10))),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                        text: addressCubit
                                                                .addList?[index]
                                                                .text ??
                                                            "",
                                                        size: mediumFont,
                                                        clr: black000000Color,
                                                        fontWeight: normal),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                              ));
                        }),
                        const SizedBox(
                          height: 10,
                        ),
                        Builder(builder: (context) {
                          final errorCubit = checkoutCubit.selectedErrorAddress;
                          return errorCubit
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: CustomText(
                                      text: LangStrings.billingAddressVali(
                                          context),
                                      size: mediumFont,
                                      clr: redE74C3CColor,
                                      fontWeight: normal),
                                )
                              : const SizedBox();
                        }),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: whiteFFFFFFColor,
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(LangStrings.shippingAddressLbl(context)),
                        const SizedBox(height: 10),
                        Builder(builder: (context) {
                          return InkWell(
                            onTap: () {
                              checkoutCubit.shipToggleFun();
                            },
                            child: Container(
                                padding: const EdgeInsets.all(10),
                                margin:
                                    const EdgeInsets.only(left: 10, right: 10),
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(10)),
                                  border: Border.all(color: orangeFEBB22Color),
                                ),
                                child: Row(
                                  children: [
                                    CustomText(
                                        text: checkoutCubit
                                                .selectedShippingAddress.text ??
                                            LangStrings.shippingAddressVali(
                                                context),
                                        size: mediumFont,
                                        clr: black000000Color,
                                        fontWeight: semiBold),
                                    const Spacer(),
                                    const Row(
                                      children: [
                                        Icon(Icons.arrow_drop_down_outlined)
                                      ],
                                    )
                                  ],
                                )),
                          );
                        }),
                        Builder(builder: (context) {
                          return Visibility(
                              visible: checkoutCubit.shipAdd,
                              child: SizedBox(
                                child: (addressCubit.addList?.isEmpty ?? false)
                                    ? Container(
                                        width: double.infinity,
                                        height: 40,
                                        margin: const EdgeInsets.only(
                                            left: 10, right: 10, top: 10),
                                        decoration: BoxDecoration(
                                            color: Colors.orange,
                                            borderRadius:
                                                BorderRadius.circular(10)
                                            // shape: BoxShape.circle
                                            ),
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.pushNamed(context,
                                                    RouterName.addAddressScreen,
                                                    arguments: AddressModel())
                                                .then((val) {
                                              addressCubit.getAddress();
                                              checkoutCubit.getPayment();
                                              checkoutCubit.getShip();
                                            });
                                          },
                                          child: Center(
                                            child: CustomText(
                                              text: LangStrings.addAddressLbl(
                                                  context),
                                              size: mediumFont,
                                              clr: whiteFFFFFFColor,
                                              fontWeight: semiBold,
                                            ),
                                          ),
                                        ),
                                      )
                                    : ListView.separated(
                                        shrinkWrap: true,
                                        padding: const EdgeInsets.all(10),
                                        separatorBuilder: (context, index) =>
                                            const SizedBox(
                                          height: 10,
                                        ),
                                        itemCount:
                                            addressCubit.addList?.length ?? 0,
                                        itemBuilder: (context, index) {
                                          return SingleChildScrollView(
                                            child: InkWell(
                                              onTap: () {
                                                checkoutCubit
                                                    .getSelectedShippingAddress(
                                                        addressCubit
                                                            .addList![index]);
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color:
                                                            orangeFEBB22Color),
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                10))),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    CustomText(
                                                        text: addressCubit
                                                                .addList?[index]
                                                                .text ??
                                                            "",
                                                        size: mediumFont,
                                                        clr: black000000Color,
                                                        fontWeight: normal),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                              ));
                        }),
                        const SizedBox(
                          height: 10,
                        ),
                        Builder(builder: (context) {
                          final errorCubit = checkoutCubit.shipError;
                          return errorCubit
                              ? Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: CustomText(
                                      text: LangStrings.shippingAddressVali(
                                          context),
                                      size: mediumFont,
                                      clr: redE74C3CColor,
                                      fontWeight: normal),
                                )
                              : const SizedBox();
                        }),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  _buildHeader(LangStrings.paymentMethodLbl(context)),
                  Builder(builder: (context) {
                    return Container(
                        width: double.infinity,
                        height: 110,
                        decoration: const BoxDecoration(
                          color: whiteFFFFFFColor,
                          borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(10),
                              bottomLeft: Radius.circular(10)),
                        ),
                        child: ListView.builder(
                          itemCount: checkoutCubit.paymentList?.length,
                          itemBuilder: (context, index) {
                            return RadioListTile<int>(
                              activeColor: _selectedValue == index
                                  ? orangeFEBB22Color
                                  : lightGreyBFBFBFColor,
                              title: Row(
                                children: [
                                  CustomText(
                                    text: checkoutCubit
                                            .paymentList?[index].text ??
                                        "",
                                    size: mediumFont,
                                    clr: black000000Color,
                                    fontWeight: medium,
                                  ),
                                ],
                              ),
                              value: index,
                              groupValue: _selectedValue,
                              onChanged: (value) {
                                _selectedValue = value!;
                                paymentId =
                                    checkoutCubit.paymentList![index].id!;
                                setState(() {});
                              },
                            );
                          },
                        ));
                  }),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          color: whiteFFFFFFColor,
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        child: SafeArea(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: getAmount("${widget.courseModel?.salePrice ?? 0}")
                    .toString(),
                size: largeMediumFont,
                clr: Colors.orange,
                fontWeight: medium,
              ),
              const Spacer(),
              InkWell(
                onTap: () async {
                  if (_selectedValue == 0) {
                    if (checkoutCubit.selectedBillingAddress.id == 0 ||
                        checkoutCubit.selectedBillingAddress.id == null) {
                      CommonLoading.showSnackBar(
                          context,
                          LangStrings.billingAddressVali(context),
                          SnackBarTypes.failure);
                    } else if (checkoutCubit.selectedShippingAddress.id == 0 &&
                        checkoutCubit.selectedShippingAddress.id == null) {
                      CommonLoading.showSnackBar(
                          context,
                          LangStrings.shippingAddressVali(context),
                          SnackBarTypes.failure);
                    } else {
                      checkoutCubit.saveOnlineCourse(
                          orderNumber: orderNumber.toString(),
                          billingAddressId:
                              checkoutCubit.selectedBillingAddress.id,
                          paymentId: paymentId,
                          shippingAddressId:
                              checkoutCubit.selectedShippingAddress.id,
                          price: widget.courseModel?.salePrice,
                          mrpPrice: widget.courseModel?.mrpPrice,
                          course: CourseListJson(
                            courseId: widget.courseModel?.courseId,
                            quantity: widget.courseModel?.quantity,
                            mrpPrice: widget.courseModel?.mrpPrice?.toInt(),
                            salePrice: widget.courseModel?.salePrice?.toInt(),
                            courseName:
                                widget.courseModel?.courseName.toString(),
                            discountPrice:
                                widget.courseModel?.discountPrice?.toInt(),
                            taxPrice: 0,
                            shippingPrice:
                                widget.courseModel?.shippingPrice?.toInt(),
                            totalPrice: widget.courseModel?.mrpPrice?.toInt(),
                            dataProcess: 2,
                          ));
                    }
                  } else {
                    if (checkoutCubit.selectedBillingAddress.id == 0) {
                      checkoutCubit.errorFun();
                    } else if (checkoutCubit.selectedShippingAddress.id == 0) {
                      checkoutCubit.errorShipFun();
                    } else if (paymentId == 0) {
                      CommonLoading.showSnackBar(
                          context,
                          LangStrings.paymentMethodVali(context),
                          SnackBarTypes.failure);
                    } else if (checkoutCubit.selectedShippingAddress.id == 0) {
                      CommonLoading.showSnackBar(
                          context,
                          LangStrings.shippingMethodVali(context),
                          SnackBarTypes.failure);
                    } else {
                      checkoutCubit.saveOnlineCourseInAppPurchase(
                          orderNumber: orderNumber.toString(),
                          billingAddressId: checkoutCubit.selectedBillingAddress.id,
                          paymentId: paymentId,
                          shippingAddressId: checkoutCubit.selectedShippingAddress.id,
                          price: widget.courseModel?.salePrice,
                          mrpPrice: widget.courseModel?.mrpPrice,
                          course: CourseListJson(
                            courseId: widget.courseModel?.courseId,
                            quantity: widget.courseModel?.quantity,
                            mrpPrice: widget.courseModel?.mrpPrice?.toInt(),
                            salePrice: widget.courseModel?.salePrice?.toInt(),
                            courseName: widget.courseModel?.courseName.toString(),
                            discountPrice: widget.courseModel?.discountPrice?.toInt(),
                            taxPrice: 0,
                            shippingPrice: widget.courseModel?.shippingPrice?.toInt(),
                            totalPrice: widget.courseModel?.mrpPrice?.toInt(),
                            dataProcess: 2,
                          ),
                          productIds: [widget.courseModel?.courseCode ?? ""]);
                    }
                  }
                },
                child: Container(
                  width: 120,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      LangStrings.confLbl(context),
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
        ),
      ),
    );
  }

  Widget _buildHeader(String text) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: orangeFEBB22Color,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(10),
          topLeft: Radius.circular(10),
        ),
      ),
      child: Center(
        child: CustomText(
          text: text,
          size: largeMediumFont,
          clr: whiteFFFFFFColor,
          fontWeight: medium,
        ),
      ),
    );
  }

  Future<dynamic> orderPlaceDialog(BuildContext context, bool willPopScreen) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => PopScope(
        canPop: willPopScreen,
        child: AlertDialog(
          alignment: Alignment.center,
          title: const Text(
            "🎉",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 40),
          ),
          content: SizedBox(
            height: 90,
            child: Column(
              children: [
                CustomText(
                  text: LangStrings.thankLbl(context),
                  size: extraLargeFont,
                  fontWeight: semiBold,
                  clr: black000000Color,
                  textAlign: TextAlign.center,
                ),
                CustomText(
                  text: LangStrings.orderPlaceSccLbl(context),
                  size: mediumFont,
                  fontWeight: semiBold,
                  clr: black000000Color,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 5,
                ),
                CustomText(
                  text: LangStrings.contSecLbl(context),
                  size: smallFont,
                  fontWeight: semiBold,
                  clr: lightGrey757575Color,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: orangeFEBB22Color,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                minimumSize: const Size(85, 35),
              ),
              onPressed: () async {
                Navigator.pop(context);
                Navigator.popAndPushNamed(context, RouterName.navigationScreen,
                    arguments: 0);
              },
              child: Text(
                LangStrings.okLbl(context),
                style: GoogleFonts.rubik(
                  textStyle: const TextStyle(
                    color: whiteFFFFFFColor,
                    fontWeight: semiBold,
                    fontSize: largeFont,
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
