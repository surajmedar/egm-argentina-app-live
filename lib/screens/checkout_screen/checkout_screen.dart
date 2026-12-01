import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/models/response/address_list_response_model.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/utils/stripe_payment_manager.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';
import '../../injection.dart';
import '../../language_provider/language_screen.dart';
import '../../models/response/address_detail_response_model.dart';
import '../../models/response/cart_list_response_model.dart';
import '../../utils/common_extension.dart';
import '../../utils/router_name.dart';
import '../address_screen/address_cubit.dart';
import '../cart_screen/cart_list_cubit.dart';
import '../widgets/custom_text.dart';
import 'checkout_cubit.dart';

class CheckoutScreen extends StatefulWidget {
  final CartModel? cartModel;

  const CheckoutScreen({super.key, this.cartModel});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String orderNumber = "";
  int paymentId = 0;
  int _selectedValue = -1;
  int _shipValue = -1;

  @override
  void initState() {
    orderNumber = "ROM-${generateRandomString(20)}";
    initialApi(context);
    super.initState();
  }

  initialApi(BuildContext context) {
    Future.delayed(const Duration(microseconds: 500), () async {
      if (context.mounted) {
        context.read<CheckoutCubit>().getPayment();
        context.read<AddressCubit>().getAddress();
        context.read<CheckoutCubit>().getShip();
      }
    });
  }

  void showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(
          callBack: () {
            initialApi(context);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final addressCubit = context.watch<AddressCubit>();
    final checkoutCubit = context.watch<CheckoutCubit>();

    return Scaffold(
      backgroundColor: const Color(0xFFe5eafd),
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: _appContainer(context, addressCubit, checkoutCubit),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocConsumer<CheckoutCubit, CheckoutState>(
            listener: (context, state) => _buildListener(state, context),
            builder: (context, state) {
              return Column(
                children: [
                  const SizedBox(height: 10),
                  _buildAddressSection(
                    context,
                    checkoutCubit.selectedBillingAddress,
                    LangStrings.billingAddressLbl(context),
                    checkoutCubit.toggleFun,
                    addressCubit,
                    checkoutCubit.isOpened,
                    checkoutCubit.selectedErrorAddress,
                    (address) =>
                        checkoutCubit.getSelectedBillingAddress(address),
                    "billing",
                  ),
                  const SizedBox(height: 10),
                  _buildAddressSection(
                    context,
                    checkoutCubit.selectedShippingAddress,
                    LangStrings.shippingAddressLbl(context),
                    checkoutCubit.shipToggleFun,
                    addressCubit,
                    checkoutCubit.shipAdd,
                    checkoutCubit.shipError,
                    (address) =>
                        checkoutCubit.getSelectedShippingAddress(address),
                    "shipping",
                  ),
                  const SizedBox(height: 10),
                  _buildHeader(LangStrings.paymentMethodLbl(context)),
                  _buildPaymentMethodList(checkoutCubit),
                  const SizedBox(height: 10),
                  _buildHeader(LangStrings.shippingMethodLbl(context)),
                  _buildShippingMethodList(checkoutCubit),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: _bottomBarView(checkoutCubit),
    );
  }

  Widget _buildAddressSection(
    BuildContext context,
    AddressList selectedAddress,
    String title,
    VoidCallback toggleFun,
    AddressCubit addressCubit,
    bool isVisible,
    bool hasError,
    Function(AddressList) onSelect,
    String type,
  ) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: whiteFFFFFFColor,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(title),
          const SizedBox(height: 10),
          _buildSelectableAddress(
            context,
            selectedAddress,
            toggleFun,
            type == "billing"
                ? LangStrings.selectBillLbl(context)
                : LangStrings.selectShippingAddressLbl(context),
          ),
          Visibility(
            visible: isVisible,
            child: _buildAddressList(context, addressCubit, onSelect),
          ),
          const SizedBox(height: 10),
          if (hasError)
            Padding(
              padding: const EdgeInsets.only(left: 12.0),
              child: CustomText(
                text: type == "billing"
                    ? LangStrings.billingAddressVali(context)
                    : LangStrings.shippingAddressVali(context),
                size: mediumFont,
                clr: redE74C3CColor,
                fontWeight: normal,
              ),
            ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildSelectableAddress(
    BuildContext context,
    AddressList selectedAddress,
    VoidCallback toggleFun,
    String msg,
  ) {
    return InkWell(
      onTap: toggleFun,
      child: Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          border: Border.all(color: orangeFEBB22Color),
        ),
        child: Row(
          children: [
            CustomText(
              text: selectedAddress.text ?? msg,
              size: mediumFont,
              clr: black000000Color,
              fontWeight: semiBold,
            ),
            const Spacer(),
            const Icon(Icons.arrow_drop_down_outlined),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressList(
    BuildContext context,
    AddressCubit addressCubit,
    Function(AddressList) onSelect,
  ) {
    if (addressCubit.addList?.isEmpty ?? true) {
      return _buildAddAddressButton(context);
    }

    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsets.all(10),
      separatorBuilder: (context, index) => const SizedBox(height: 10),
      itemCount: addressCubit.addList?.length ?? 0,
      itemBuilder: (context, index) {
        final address = addressCubit.addList![index];
        return InkWell(
          onTap: () => onSelect(address),
          child: _buildAddressItem(address),
        );
      },
    );
  }

  Widget _buildAddressItem(AddressList address) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: orangeFEBB22Color),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: CustomText(
        text: address.text ?? "",
        size: mediumFont,
        clr: black000000Color,
        fontWeight: normal,
      ),
    );
  }

  Widget _buildAddAddressButton(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            RouterName.addAddressScreen,
            arguments: AddressModel(),
          ).then((_) {
            if (context.mounted) {
              context.read<AddressCubit>().getAddress();
            }
          });
        },
        child: Center(
          child: CustomText(
            text: LangStrings.addAddressLbl(context),
            size: mediumFont,
            clr: whiteFFFFFFColor,
            fontWeight: semiBold,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentMethodList(CheckoutCubit checkoutCubit) {
    return Container(
      width: double.infinity,
      height: 110,
      decoration: const BoxDecoration(
        color: whiteFFFFFFColor,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
      ),
      child: ListView.builder(
        itemCount: checkoutCubit.paymentList?.length ?? 0,
        itemBuilder: (context, index) {
          return RadioListTile<int>(
            activeColor: _selectedValue == index
                ? orangeFEBB22Color
                : lightGreyBFBFBFColor,
            title: CustomText(
              text: checkoutCubit.paymentList?[index].text ?? "",
              size: mediumFont,
              clr: black000000Color,
              fontWeight: medium,
            ),
            value: index,
            groupValue: _selectedValue,
            onChanged: (value) {
              setState(() {
                _selectedValue = value!;
                paymentId = checkoutCubit.paymentList![index].id!;
              });
            },
          );
        },
      ),
    );
  }

  Widget _buildShippingMethodList(CheckoutCubit checkoutCubit) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: const BoxDecoration(
        color: whiteFFFFFFColor,
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
      ),
      child: ListView.builder(
        itemCount: checkoutCubit.shippingList?.length,
        itemBuilder: (context, index) {
          return RadioListTile<int>(
            activeColor:
                _shipValue == index ? orangeFEBB22Color : lightGreyBFBFBFColor,
            title: CustomText(
              text: checkoutCubit.shippingList?[index].text ?? "",
              size: mediumFont,
              clr: black000000Color,
              fontWeight: medium,
            ),
            value: index,
            groupValue: _shipValue,
            onChanged: (value) {
              setState(() {
                _shipValue = value!;
              });
            },
          );
        },
      ),
    );
  }

  void _buildListener(CheckoutState state, BuildContext context) {
    if (state is CheckoutSuccess) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        RouterName.landingScreen,
        ModalRoute.withName(RouterName.checkoutScreen),
        arguments: 0,
      );
    }
  }

  BlocBuilder<CheckoutCubit, CheckoutState> _bottomBarView(
    CheckoutCubit checkoutCubit,
  ) {
    return BlocBuilder<CheckoutCubit, CheckoutState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: OrderSummaryCard(
            selectedValue: _selectedValue,
            selectedBillingAddress: checkoutCubit.selectedBillingAddress,
            cartModel: widget.cartModel,
            paymentId: paymentId,
            orderNumber: orderNumber,
            selectedAddress: checkoutCubit.selectedShippingAddress,
            shipMethod: _shipValue,
          ),
        );
      },
    );
  }

  Container _appContainer(
    BuildContext context,
    AddressCubit addressCubit,
    CheckoutCubit checkoutCubit,
  ) {
    return Container(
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
                child: Image.asset("assets/images/app_logo_2.png", height: 50),
              ),
              const SizedBox(width: 20),
              const Spacer(),
              InkWell(
                onTap: () {
                  showLanguageBottomSheet(context);
                },
                child: const Icon(Icons.language, color: orangeFEBB22Color),
              ),
              const SizedBox(width: 7),
              BlocProvider(
                create: (context) => getIt<CartListCubit>(),
                child: const CommonCart(),
              ),
              Container(
                padding: const EdgeInsets.all(7),
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(10),
                  // shape: BoxShape.circle
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouterName.addAddressScreen,
                      arguments: AddressModel(),
                    ).then((val) {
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
}

class OrderSummaryCard extends StatefulWidget {
  final int? selectedValue;
  final int? paymentId;
  final String? orderNumber;
  final CartModel? cartModel;
  final AddressList? selectedBillingAddress;
  final AddressList? selectedAddress;
  final int? shipMethod;

  const OrderSummaryCard({
    super.key,
    this.selectedValue,
    this.selectedBillingAddress,
    this.paymentId,
    this.cartModel,
    this.orderNumber,
    this.selectedAddress,
    this.shipMethod,
  });

  @override
  State<OrderSummaryCard> createState() => _OrderSummaryCardState();
}

class _OrderSummaryCardState extends State<OrderSummaryCard> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CheckoutCubit>();

    return BlocConsumer<CheckoutCubit, CheckoutState>(
      listener: (context, state) {
        if (state is CheckoutPaymentSuccess) {
          _showOrderPlaceDialog(context);
        } else if (state is CheckoutError) {
          _showSnackBar(context, state.message ?? "", SnackBarTypes.failure);
        }
      },
      builder: (context, state) {
        return _buildCard(context, state, cubit);
      },
    );
  }

  void _showOrderPlaceDialog(BuildContext context) {
    final orderStatus = widget.selectedValue == 0
        ? LangStrings.orderPlaceSccLbl(context)
        : LangStrings.orderPurchSccLbl(context);
    orderPlaceDialog(context, false, orderStatus, widget.selectedValue);
  }

  void _showSnackBar(BuildContext context, String message, SnackBarTypes type) {
    CommonLoading.showSnackBar(context, message, type);
  }

  Widget _buildCard(
    BuildContext context,
    CheckoutState state,
    CheckoutCubit cubit,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: whiteFFFFFFColor,
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAmountText(),
          const Spacer(),
          _buildConfirmButton(context, state, cubit),
        ],
      ),
    );
  }

  Widget _buildAmountText() {
    return CustomText(
      text: getAmount("${widget.cartModel?.totalProductPrice ?? 0}").toString(),
      size: largeMediumFont,
      clr: Colors.orange,
      fontWeight: medium,
    );
  }

  Widget _buildConfirmButton(
    BuildContext context,
    CheckoutState state,
    CheckoutCubit cubit,
  ) {
    return GestureDetector(
      onTap: () => _onConfirmButtonPressed(context, cubit),
      child: Container(
        width: 120,
        height: 30,
        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: state is CheckoutLoading
              ? const CircularProgressIndicator()
              : Text(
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
    );
  }

  void _onConfirmButtonPressed(BuildContext context, CheckoutCubit cubit) {
    if (_isInputValid(context)) {
      if (widget.selectedValue == 0) {
        _processOrder(cubit);
      } else {
        _processPayment(context, cubit);
      }
    }
  }

  bool _isInputValid(BuildContext context) {
    if (widget.selectedBillingAddress?.id == null ||
        widget.selectedBillingAddress?.id == 0) {
      _showSnackBar(
        context,
        LangStrings.billingAddressVali(context),
        SnackBarTypes.failure,
      );
      return false;
    }
    if (widget.selectedAddress?.id == null || widget.selectedAddress?.id == 0) {
      _showSnackBar(
        context,
        LangStrings.shippingAddressVali(context),
        SnackBarTypes.failure,
      );
      return false;
    }
    if (widget.selectedValue == -1) {
      _showSnackBar(
        context,
        LangStrings.paymentMethodVali(context),
        SnackBarTypes.failure,
      );
      return false;
    }
    if (widget.shipMethod == -1) {
      _showSnackBar(
        context,
        LangStrings.shippingMethodVali(context),
        SnackBarTypes.failure,
      );
      return false;
    }
    return true;
  }

  void _processOrder(CheckoutCubit cubit) {
    cubit.saveProduct(
      widget.cartModel?.userCartId,
      widget.cartModel?.totalProductPrice,
      widget.cartModel?.orderDiscountPrice,
      widget.cartModel?.totalShippingPrice,
      widget.cartModel?.totalDiscountPrice,
      widget.cartModel?.totalOrderPrice,
      widget.cartModel?.totalTaxPrice,
      widget.cartModel?.cartProductList,
      widget.cartModel?.totalMrpProductPrice,
      widget.selectedBillingAddress!.id,
      widget.selectedAddress!.id,
      widget.paymentId,
      widget.cartModel?.totalSalesProductPrice,
      widget.orderNumber,
    );
  }

  Future<void> _processPayment(
      BuildContext context, CheckoutCubit cubit) async {
    if (context.mounted) {
      CustomBrainTreeClass.braintreePayment(context,
              amount: "${widget.cartModel?.totalOrderPrice?.toInt() ?? 0}",
              currency: UserSessionManager.getCurrencyCode(),
              name:
                  "${UserSessionManager.getFName()} ${UserSessionManager.getLName()}",
              address: widget.selectedAddress?.text ?? "",
              email: UserSessionManager.getEmail(),
          phone: '')
          .then((val) async {
        if (val) {
          if (mounted) {
            _processOrder(cubit);
          }
        } else {
          if (context.mounted) {
            CommonLoading.showSnackBar(
                context,
                LangStrings.paymentProcessFailedTryAgain(context),
                SnackBarTypes.failure);
          }
        }
      });
    }
  }

  Future<dynamic> orderPlaceDialog(
    BuildContext context,
    bool willPopScreen,
    String orderStatus,
    int? selectValue,
  ) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => PopScope(
        canPop: willPopScreen,
        onPopInvokedWithResult: (didPop, val) {
          if (!didPop) {}
        },
        child: AlertDialog(
          alignment: Alignment.center,
          title: const Text(
            "🎉",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 40),
          ),
          content: SizedBox(
            height: selectValue == 1 ? 90 : 50,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildCustomText(
                  context,
                  LangStrings.thankLbl(context),
                  20,
                ),
                _buildCustomText(context, orderStatus, 14),
                if (selectValue == 1) ...[
                  const SizedBox(height: 5),
                  _buildCustomText(
                    context,
                    LangStrings.contSecLbl(context),
                    12,
                    lightGrey757575Color,
                  ),
                ],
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
              onPressed: () {
                Navigator.pop(context);
                Navigator.popAndPushNamed(
                  context,
                  RouterName.orderListScreen,
                );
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

  Widget _buildCustomText(
    BuildContext context,
    String text,
    double size, [
    Color? color,
  ]) {
    return CustomText(
      text: text,
      size: size,
      fontWeight: semiBold,
      clr: color ?? black000000Color,
      textAlign: TextAlign.center,
    );
  }
}

class CheckAppBar extends StatelessWidget {
  const CheckAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 148,
      color: whiteFFFFFFColor,
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [_buildAppBarContent(context), const SizedBox(height: 8)],
      ),
    );
  }

  Widget _buildAppBarContent(BuildContext context) {
    return Row(
      children: [
        _buildLogo(),
        const SizedBox(width: 20),
        const Spacer(),
        _buildLanguageButton(context),
        const SizedBox(width: 7),
        _buildCart(),
        _buildProfileImage(),
      ],
    );
  }

  Widget _buildLogo() {
    return Container(
      color: Colors.white,
      child: Image.asset("assets/images/app_logo_2.png", height: 50),
    );
  }

  Widget _buildLanguageButton(BuildContext context) {
    return InkWell(
      onTap: () => _showLanguageBottomSheet(context),
      child: const Icon(Icons.language, color: orangeFEBB22Color),
    );
  }

  Widget _buildCart() {
    return BlocProvider(
      create: (context) => getIt<CartListCubit>(),
      child: const CommonCart(),
    );
  }

  Widget _buildProfileImage() {
    return Container(
      height: 50,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: whiteFFFFFFColor,
        shape: BoxShape.circle,
        border: Border.all(color: orangeFEBB22Color),
      ),
      child: Image.network(
        "${Constants.baseUrl2}Profile/User/0ba4937e-6ab8-47dc-befb-6f1f784a0014.png",
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return LanguageBottomSheetScreen(callBack: () {});
      },
    );
  }
}
