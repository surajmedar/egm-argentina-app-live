import 'package:dropdown_search/dropdown_search.dart';
import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/constant_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/constant_color.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import 'package:egmfoundation/utils/stripe_payment_manager.dart';
import 'package:egmfoundation/screens/donate_amount_screen/donate_amount_cubit.dart';

class DonateAmountScreen extends StatefulWidget {
  const DonateAmountScreen({Key? key}) : super(key: key);

  @override
  State<DonateAmountScreen> createState() => _DonateAmountScreenState();
}

class _DonateAmountScreenState extends State<DonateAmountScreen> {
  final dropDownKey = GlobalKey<DropdownSearchState>();
  final TextEditingController instructionController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController donorAddressController = TextEditingController();
  final TextEditingController taxIntiNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    initialApi();
  }

  initialApi() async {
    final cubit = context.read<DonateAmountCubit>();
    cubit.initIndVal();
    await cubit.getCauseData();
    await cubit.getPhoneCode();
    await cubit.getCurrency();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DonateAmountCubit>();

    return PopScope(
      canPop: cubit.willPopScreen,
      onPopInvokedWithResult: (didPop, val) {},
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
        body: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Scrollbar(
            thumbVisibility: true,
            trackVisibility: true,
            thickness: 3,
            child: SingleChildScrollView(
              child: BlocConsumer<DonateAmountCubit, DonateAmountState>(
                listener: (context, state) {
                  if (state is DonationSuccess) {
                    cubit.willPopScreen = false;
                    showDonationThankDialog(context,
                        "${cubit.currencySymbolVar} ${amountController.text}");
                  } else if (state is TermsAndConditionVali) {
                    CommonLoading.showSnackBar(
                        context,
                        LangStrings.selectTermsAndConditionsVali(context),
                        SnackBarTypes.failure);
                  } else if (state is CurrencyRefresh) {
                    amountController.text = "";
                  }
                },
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        _buildCurrencySelector(cubit),
                        const SizedBox(height: 20),
                        _buildQuickAmountButtons(cubit),
                        const SizedBox(height: 20),
                        _buildTextField(
                            amountController,
                            LangStrings.amountEmptyVali(context),
                            "number",
                            "assets/images/pngs/donation/money.svg",
                            cubit.amountValidation),
                        DropdownSearch<String>(
                          key: dropDownKey,
                          selectedItem: cubit.selectedCause,
                          items: (filter, _) => cubit.getCauses(),
                          onChanged: (String? selected) {
                            cubit.selectedCauseFunc(selected ?? "");
                          },
                          decoratorProps: DropDownDecoratorProps(
                            decoration: InputDecoration(
                              labelText:
                                  LangStrings.selectDonationCauseVali(context),
                              labelStyle: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  fontWeight: normal,
                                  fontSize: largeMediumFont,
                                  color: greys777777Color,
                                ),
                              ),
                              errorText: cubit.causeValidation,
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: greyWhiteE7DFDFColor, width: 1.0),
                              ),
                              errorBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.red,
                                  // Red border when there's an error and the field is NOT focused
                                  width: 1.0,
                                ),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                          ),
                          popupProps: PopupProps.menu(
                            fit: FlexFit.loose,
                            constraints: const BoxConstraints(),
                            containerBuilder: (ctx, popupWidget) {
                              return Container(
                                color: Colors.white,
                                child: popupWidget,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildTextField(
                            instructionController,
                            LangStrings.enterInstructionsIfAny(context),
                            "",
                            "assets/images/pngs/donation/informations.png",
                            ""),
                        _buildTextField(
                            nameController,
                            LangStrings.enterNameLbl(context),
                            "",
                            "assets/images/pngs/donation/user.png",
                            cubit.userNameValidation),
                        _buildTextField(
                            emailController,
                            LangStrings.enterEmailLbl(context),
                            "email",
                            "assets/images/pngs/donation/mail.png",
                            cubit.emailValidation),
                        _buildPhoneNumberField(cubit),
                        _buildTextField(
                            donorAddressController,
                            LangStrings.enterAddressPlace(context),
                            "",
                            "assets/images/pngs/donation/pin.png",
                            cubit.addressValidation),
                        TextField(
                          controller: taxIntiNumberController,
                          cursorColor: black101010Color,
                          keyboardType: const TextInputType.numberWithOptions(
                              signed: true, decimal: false),
                          textInputAction: TextInputAction.done,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                            SpecificFormatInputFormatter(),
                          ],
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                fontWeight: normal,
                                fontSize: mediumFont,
                                color: cubit.taxNoValidation == null
                                    ? greys777777Color
                                    : black000000Color),
                          ),
                          decoration: InputDecoration(
                            counterStyle: const TextStyle(
                              height: double.minPositive,
                            ),
                            filled: true,
                            fillColor: whiteFFFFFFColor,
                            hintText: LangStrings.enterTaxIDNumber(context),
                            hintStyle: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                    fontWeight: normal,
                                    fontSize: smallFont,
                                    color: cubit.taxNoValidation != null
                                        ? redE74C3CColor
                                        : greys777777Color)),
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 0.0, horizontal: 12.0),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: cubit.taxNoValidation != null
                                    ? redE74C3CColor
                                    : greyWhiteE7DFDFColor,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: cubit.taxNoValidation != null
                                    ? redE74C3CColor
                                    : greyWhiteE7DFDFColor,
                              ),
                            ),
                          ),
                        ),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          checkColor: Colors.white,
                          activeColor: Colors.blueAccent,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Text(
                            LangStrings.agreeTermsAndConditions(context),
                            style: const TextStyle(
                                color: Colors.black, fontSize: mediumFont),
                          ),
                          value: cubit.isTermAndCondition,
                          onChanged: (value) {
                            cubit.selectedTermAndCondition(value ?? false);
                          },
                        ),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          checkColor: Colors.white,
                          activeColor: Colors.blueAccent,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Text(
                            LangStrings.needOfficialReceipt(context),
                            style: const TextStyle(
                                color: Colors.black, fontSize: mediumFont),
                          ),
                          value: cubit.isOfficialReceipt,
                          onChanged: (value) {
                            cubit.selectedOfficialReceipt(value ?? false);
                          },
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNavigationBar(context, cubit),
      ),
    );
  }

  Widget _buildCurrencySelector(DonateAmountCubit cubit) {
    if (cubit.currencyListVar == null ||
        (cubit.currencyListVar?.isEmpty ?? false)) {
      return const SizedBox();
    }

    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cubit.currencyListVar?.length,
        itemBuilder: (context, index) {
          final currency = cubit.currencyListVar?[index];
          return GestureDetector(
            onTap: () {
              cubit.initIndVal(currency: currency!);
            },
            child: Container(
              width: 100,
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.all(5),
              decoration: cubit.indexVal == currency?.currencyCode
                  ? BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.blue, width: 2))
                  : commonGradientContainer(
                      borderRadius: BorderRadius.circular(15),
                    ),
              child: Center(
                child: CustomText(
                  text: currency?.currencyCode ?? "",
                  size: mediumFont,
                  fontWeight: semiBold,
                  clr: cubit.indexVal == currency?.currencyCode
                      ? Colors.blue
                      : whiteFFFFFFColor,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickAmountButtons(DonateAmountCubit cubit) {
    final list = cubit.amountList;
    if (list == null || list.isEmpty) {
      return const SizedBox();
    }

    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        itemBuilder: (context, index) {
          final amount = list[index];
          return _currencyWidget(
              amount: amount.text ?? "",
              currency: cubit.indexVal == ""
                  ? cubit.currencyListVar?.first.currencyCode ?? ""
                  : cubit.indexVal);
        },
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint,
      String type, String prefixIcon, String? errorColor) {
    return type == "number"
        ? CustomNumberField(
            suffix: false,
            obSecure: false,
            type: type,
            maxLength: 10,
            hintText: hint,
            textController: controller,
            prefix: false,
            errorColor: errorColor?.isNotEmpty,
          )
        : CustomTextField(
            suffix: false,
            obSecure: false,
            type: type,
            hintText: hint,
            textController: controller,
            prefix: false,
            errorColor: errorColor?.isNotEmpty,
          );
  }

  Widget _buildPhoneNumberField(DonateAmountCubit cubit) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _showPhoneCodeDialog(cubit),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8.0, vertical: 13.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: greyWhiteE7DFDFColor),
              borderRadius: const BorderRadius.all(Radius.circular(5.0)),
            ),
            child: Text(cubit.selectedCountryCode,
                style: const TextStyle(color: Colors.black)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildTextField(
              phoneController,
              LangStrings.contactNumberLbl(context),
              "number",
              "$pngDonationAssetsBasePath/telephone.png",
              cubit.mobileValidation),
        ),
      ],
    );
  }

  Future<void> _showPhoneCodeDialog(DonateAmountCubit cubit) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: SizedBox(
            height: 500,
            child: cubit.phoneCodeList?.isEmpty ?? true
                ? Text(LangStrings.noDataLbl(context))
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: cubit.phoneCodeList?.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(cubit.phoneCodeList![index].text ?? ""),
                        onTap: () {
                          setState(() {
                            cubit.selectedCountryCode =
                                cubit.phoneCodeList![index].id ?? "";
                          });
                          Navigator.of(context).pop();
                        },
                      );
                    },
                  ),
          ),
        );
      },
    );
  }

  Widget _buildBottomNavigationBar(
      BuildContext context, DonateAmountCubit cubit) {
    return Container(
      padding: const EdgeInsets.all(10),
      child: SafeArea(
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: ButtonWidget(
            isLoading: false,
            text: LangStrings.confLbl(context),
            containerColor: orangeFEBB22Color,
            fun: () async {
              final isValid = await cubit.donationValidations(
                context,
                amountController.text,
                nameController.text,
                emailController.text,
                phoneController.text,
                donorAddressController.text,
                taxIntiNumberController.text,
                instructionController.text,
              );
              if (isValid) {
                if (context.mounted) {
                  CustomBrainTreeClass.braintreePayment(
                      context,
                      amount: amountController.text,
                      currency: cubit.indexVal,
                      name: nameController.text,
                      email: emailController.text,
                      phone: phoneController.text,
                      address: donorAddressController.text,
                      countryString: countryString
                  ).then((val) async {
                    if (val == true) {
                      if (context.mounted) {
                        await cubit.getSaveDonations(
                            context,
                            amountController.text,
                            nameController.text,
                            emailController.text,
                            phoneController.text,
                            donorAddressController.text,
                            taxIntiNumberController.text,
                            val ? 2 : 3,
                            instructionController.text
                        );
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
            },
            width: double.infinity,
            height: 40,
          ),
        ),
      ),
    );
  }

  Future<void> showDonationThankDialog(
      BuildContext context, String amount) async {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => AlertDialog(
        alignment: Alignment.center,
        title: const Text(
          "🎉",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 40),
        ),
        content: SingleChildScrollView(
          child: Column(children: [
            CustomText(
              text: LangStrings.thankLbl(context),
              size: extraLargeFont,
              fontWeight: semiBold,
              clr: black000000Color,
              textAlign: TextAlign.center,
            ),
            CustomText(
              text:
                  "${LangStrings.thisDonationLbl(context)} $amount ${LangStrings.willGreatlyHelp(context)}",
              size: mediumFont,
              fontWeight: regular,
              clr: black000000Color,
              textAlign: TextAlign.center,
            ),
          ]),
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
              Navigator.pop(context);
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
    );
  }

  InkWell _currencyWidget({required String amount, required String currency}) {
    return InkWell(
      onTap: () {
        amountController.text = amount;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        margin: const EdgeInsets.all(4),
        decoration:
            commonGradientContainer(borderRadius: BorderRadius.circular(10)),
        child: Center(
          child: CustomText(
            text: "$amount $currency",
            size: smallFont,
            fontWeight: semiBold,
            clr: whiteFFFFFFColor,
          ),
        ),
      ),
    );
  }
}

class SpecificFormatInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Remove all non-digit characters
    String digitsOnly = text.replaceAll(RegExp(r'[^0-9]'), '');

    // Apply formatting: XX-XXXXXXXX-X
    StringBuffer buffer = StringBuffer();

    for (int i = 0; i < digitsOnly.length && i < 11; i++) {
      if (i == 2 || i == 10) buffer.write('-');
      buffer.write(digitsOnly[i]);
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
