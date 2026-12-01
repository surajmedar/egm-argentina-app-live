import 'package:egmfoundation/models/response/address_detail_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../constants/assets_base_path.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../injection.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';
import 'country_cubit.dart';

import 'package:fl_country_code_picker/fl_country_code_picker.dart';

class AddAddressScreen extends StatefulWidget {
  final AddressModel addressModel;

  const AddAddressScreen({super.key, required this.addressModel});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController landmarkController = TextEditingController();
  TextEditingController postCodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController searchCountryController = TextEditingController();
  TextEditingController searchStateController = TextEditingController();
  TextEditingController searchCityController = TextEditingController();
  String searchCountry = "";
  String searchState = "";
  String searchCity = "";
  String? selectedCity;
  String? selectedState;
  String? selectedCountry;
  String _selectedCountryCode = '+54';

  int? selectedCityId;
  int? selectedStateId;
  int? selectedCountryId;

  bool isCityDropdownOpened = false;
  bool isStateDropdownOpened = false;
  bool isCountryDropdownOpened = false;

  final countryPicker = const FlCountryCodePicker();

  @override
  void initState() {
    super.initState();
    setAddressData();
    initialApi();
  }

  void setAddressData() {
    nameController.text = widget.addressModel.displayName ?? "";
    emailController.text = widget.addressModel.emailId ?? "";
    _selectedCountryCode =
        widget.addressModel.countryPhoneCode ?? _selectedCountryCode;
    phoneController.text = widget.addressModel.contactNumber ?? "";
    selectedCountry = widget.addressModel.countryName ?? selectedCountry;
    selectedCountryId = widget.addressModel.countryId ?? selectedCountryId;
    selectedState = widget.addressModel.stateName ?? selectedState;
    selectedStateId = widget.addressModel.stateId ?? selectedStateId;
    selectedCity = widget.addressModel.cityName ?? selectedCity;
    selectedCityId = widget.addressModel.cityId ?? selectedCityId;
    addressController.text = widget.addressModel.addressLine1 ?? "";
    landmarkController.text = widget.addressModel.landmark ?? "";
    postCodeController.text =
        widget.addressModel.pinCode == null
            ? ""
            : widget.addressModel.pinCode.toString();
  }

  initialApi() {
    context.read<CountryCubit>().getCountry();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CountryCubit>();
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: BlocConsumer<CountryCubit, CountryState>(
            listener: (context, state) {
              if (state is AddressSuccess) {
                CommonLoading.showSnackBar(
                  context,
                  state.message ?? "",
                  SnackBarTypes.success,
                );
              } else if (state is CountryAddressErr) {
                CommonLoading.showSnackBar(
                  context,
                  state.message ?? "",
                  SnackBarTypes.failure,
                );
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "${LangStrings.enterTheNameLbl(context)}:",
                    size: mediumFont,
                    fontWeight: medium,
                    clr: black000000Color,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "",
                    hintText: LangStrings.enterTheNameLbl(context),
                    textController: nameController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/user.svg",
                    errorColor: cubit.nameValidation?.isNotEmpty,
                  ),
                  // const SizedBox(height: 5),
                  CustomText(
                    text: LangStrings.enterTheEmailLbl(context),
                    size: mediumFont,
                    fontWeight: medium,
                    clr: black000000Color,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "email",
                    hintText: LangStrings.enterTheEmailLbl(context),
                    textController: emailController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/sms.svg",
                    errorColor: cubit.emailValidation?.isNotEmpty,
                  ),
                  CustomText(
                    text: LangStrings.contactNumberLbl(context),
                    size: mediumFont,
                    fontWeight: medium,
                    clr: black000000Color,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          final picked = await countryPicker.showPicker(
                            context: context,
                          );
                          if (picked != null) {
                            setState(() {
                              _selectedCountryCode = picked.dialCode;
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                            vertical: 13.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: greyWhiteE7DFDFColor),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(5.0),
                            ),
                          ),
                          child: Text(
                            _selectedCountryCode,
                            style: const TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: CustomNumberField(
                          suffix: false,
                          obSecure: false,
                          type: "number",
                          maxLength: 10,
                          hintText: LangStrings.contactEmptyVali(context),
                          textController: phoneController,
                          prefix: true,
                          prefixIcon: "$svgAssetsBasePath/call.svg",
                          errorColor: cubit.phoneController?.isNotEmpty,
                        ),
                      ),
                    ],
                  ),
                  countryWidget(cubit),
                  const SizedBox(height: 10),
                  stateWidget(cubit),
                  const SizedBox(height: 10),
                  cityWidget(cubit),
                  const SizedBox(height: 10),
                  CustomText(
                    text: LangStrings.addressLbl(context),
                    size: mediumFont,
                    fontWeight: medium,
                    clr: black000000Color,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "",
                    hintText: LangStrings.enterTheAddressLbl(context),
                    textController: addressController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/user.svg",
                    // errorText: cubit.addressController,
                    errorColor: cubit.addressController?.isNotEmpty,
                  ),
                  // const SizedBox(height: 10),
                  CustomText(
                    text: LangStrings.landMarkLbl(context),
                    size: mediumFont,
                    fontWeight: medium,
                    clr: black000000Color,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    suffix: false,
                    obSecure: false,
                    type: "",
                    hintText: LangStrings.enterLandMarkLbl(context),
                    textController: landmarkController,
                    prefix: true,
                    prefixIcon: "$svgAssetsBasePath/user.svg",
                    // errorText: cubit.landController,
                    errorColor: cubit.landController?.isNotEmpty,
                  ),
                  // const SizedBox(height: 10),
                  CustomText(
                    text: LangStrings.postCodeLbl(context),
                    size: mediumFont,
                    fontWeight: medium,
                    clr: black000000Color,
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: postCodeController,
                    cursorColor: black101010Color,
                    keyboardType: const TextInputType.numberWithOptions(
                      signed: true,
                      decimal: false,
                    ),
                    textInputAction: TextInputAction.done,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontWeight: normal,
                        fontSize: mediumFont,
                        color: black000000Color,
                      ),
                    ),
                    decoration: InputDecoration(
                      // helperText: cubit.postCodeController,
                      // helperStyle: const TextStyle(color: Colors.red),
                      filled: true,
                      fillColor: whiteFFFFFFColor,
                      hintText: LangStrings.postCodeLbl(context),
                      hintStyle: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontWeight: normal,
                          fontSize: smallFont,
                          color:
                              cubit.postCodeController!.isNotEmpty
                                  ? redE74C3CColor
                                  : greys777777Color,
                        ),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0.0,
                        horizontal: 12.0,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              cubit.postCodeController!.isNotEmpty
                                  ? redE74C3CColor
                                  : greyWhiteE7DFDFColor,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color:
                              cubit.postCodeController!.isNotEmpty
                                  ? redE74C3CColor
                                  : greyWhiteE7DFDFColor,
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.location_searching,
                        color:
                            cubit.postCodeController!.isNotEmpty
                                ? redE74C3CColor
                                : greys777777Color,
                      ),
                    ),
                    onSubmitted: (value) {
                      saveAddress(context, cubit);
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: BlocBuilder<CountryCubit, CountryState>(
        builder: (context, state) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Container(
              padding: const EdgeInsets.all(10),
              color: whiteFFFFFFColor,
              child: SafeArea(
                child: ButtonWidget(
                  isLoading: state is CountryLoading,
                  text:
                      widget.addressModel.addressId == null ||
                              widget.addressModel.addressId == 0
                          ? LangStrings.addLbl(context)
                          : LangStrings.updateLbl(context),
                  containerColor: orangeFEBB22Color,
                  fun: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                    saveAddress(context, cubit);
                  },
                  width: double.infinity,
                  height: 40,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void saveAddress(BuildContext context, CountryCubit cubit) {
    context
        .read<CountryCubit>()
        .addressValidations(
          context,
          nameController.text,
          emailController.text,
          phoneController.text,
          landmarkController.text,
          postCodeController.text,
          addressController.text,
          selectedCountry,
          selectedState,
          selectedCity,
        )
        .then((value) {
          if (value == true) {
            cubit
                .addAddress(
                  widget.addressModel.addressId == null ||
                          widget.addressModel.addressId == 0
                      ? 0
                      : widget.addressModel.addressId,
                  nameController.text,
                  emailController.text,
                  phoneController.text,
                  selectedCountryId ?? 0,
                  selectedStateId ?? 0,
                  selectedCityId ?? 0,
                  postCodeController.text,
                  _selectedCountryCode,
                  addressController.text,
                  landmarkController.text,
                )
                .then((val) {
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                });
          }
        });
  }

  BlocProvider<CountryCubit> countryWidget(cubit) {
    return BlocProvider(
      create: (context) => getIt<CountryCubit>()..getCountry(),
      child: Builder(
        builder: (context) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: LangStrings.countryLbl(context),
                size: mediumFont,
                fontWeight: medium,
                clr: black000000Color,
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap:
                    () => setState(
                      () => isCountryDropdownOpened = !isCountryDropdownOpened,
                    ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          cubit.countryEmpty
                              ? redE74C3CColor
                              : greyWhiteE7DFDFColor,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(5.0),
                    color: whiteFFFFFFColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                        ),
                        dense: true,
                        leading: Icon(
                          Icons.location_searching,
                          color:
                              cubit.countryEmpty
                                  ? redE74C3CColor
                                  : lightGrey757575Color,
                        ),
                        title: CustomText(
                          text:
                              selectedCountry ??
                              LangStrings.selectCountryLbl(context),
                          size: mediumFont,
                          fontWeight: normal,
                          clr:
                              selectedCountry != null
                                  ? black000000Color
                                  : cubit.countryEmpty
                                  ? redE74C3CColor
                                  : lightGrey757575Color,
                          overFlow: TextOverflow.ellipsis,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color:
                              cubit.countryEmpty
                                  ? redE74C3CColor
                                  : black000000Color,
                          size: mediumFont,
                        ),
                      ),
                      if (isCountryDropdownOpened)
                        BlocProvider(
                          create:
                              (context) => getIt<CountryCubit>()..getCountry(),
                          child: Builder(
                            builder: (context) {
                              return Container(
                                // height: 150,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(10.0),
                                  ),
                                ),
                                child: BlocBuilder<CountryCubit, CountryState>(
                                  builder: (context, state) {
                                    if (state is CountryLoading) {
                                      return Center(
                                        child: Container(
                                          height: 30,
                                          width: 30,
                                          padding: const EdgeInsets.all(10),
                                          child:
                                              const CircularProgressIndicator(
                                                color: orangeFEBB22Color,
                                                strokeWidth: 1.0,
                                              ),
                                        ),
                                      );
                                    } else if (state is CountrySuccess) {
                                      final filteredCountries =
                                          state.countryResponseModel.countryList
                                              ?.where(
                                                (country) => (country.text
                                                            ?.toLowerCase() ??
                                                        "")
                                                    .contains(
                                                      searchCountry
                                                          .toLowerCase(),
                                                    ),
                                              )
                                              .toList();
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            child: TextField(
                                              controller:
                                                  searchCountryController,
                                              onChanged: (value) {
                                                setState(() {
                                                  searchCountry = value;
                                                });
                                              },
                                              decoration: InputDecoration(
                                                fillColor: whiteFFFFFFColor,
                                                hintText: LangStrings.searchLbl(
                                                  context,
                                                ),
                                                hintStyle: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    fontWeight: normal,
                                                    fontSize: smallFont,
                                                    color: greys777777Color,
                                                  ),
                                                ),
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 0.0,
                                                      horizontal: 12.0,
                                                    ),
                                                enabledBorder:
                                                    const OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            greyWhiteE7DFDFColor,
                                                      ),
                                                    ),
                                                focusedBorder:
                                                    const OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            greyWhiteE7DFDFColor,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          ),
                                          (filteredCountries?.isEmpty ?? false)
                                              ? CustomText(
                                                text: LangStrings.noDataLbl(
                                                  context,
                                                ),
                                                size: mediumFont,
                                                clr: black000000Color,
                                                fontWeight: semiBold,
                                              )
                                              : SizedBox(
                                                height: 200,
                                                child: ListView.builder(
                                                  itemCount:
                                                      filteredCountries
                                                          ?.length ??
                                                      0,
                                                  shrinkWrap: true,
                                                  itemBuilder: (
                                                    BuildContext context,
                                                    int index,
                                                  ) {
                                                    final country =
                                                        filteredCountries?[index];
                                                    return ListTile(
                                                      dense: true,
                                                      title: CustomText(
                                                        text:
                                                            country?.text ?? "",
                                                        size: mediumFont,
                                                        clr: black000000Color,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                      onTap: () {
                                                        setState(() {
                                                          selectedCountry =
                                                              country?.text;
                                                          selectedCountryId =
                                                              country?.id;
                                                          isCountryDropdownOpened =
                                                              false;
                                                        });
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                        ],
                                      );
                                    }
                                    return Text(LangStrings.noDataLbl(context));
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  BlocProvider<CountryCubit> stateWidget(cubit) {
    return BlocProvider(
      create: (context) => getIt<CountryCubit>()..getState(selectedCountryId),
      child: Builder(
        builder: (context) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: LangStrings.stateLbl(context),
                size: mediumFont,
                fontWeight: medium,
                clr: black000000Color,
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap:
                    () => setState(
                      () => isStateDropdownOpened = !isStateDropdownOpened,
                    ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          cubit.stateEmpty
                              ? redE74C3CColor
                              : greyWhiteE7DFDFColor,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(5.0),
                    color: whiteFFFFFFColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                        ),
                        dense: true,
                        leading: Icon(
                          Icons.location_searching,
                          color:
                              cubit.stateEmpty
                                  ? redE74C3CColor
                                  : lightGrey757575Color,
                        ),
                        title: CustomText(
                          text:
                              selectedState ??
                              LangStrings.selectStateLbl(context),
                          size: mediumFont,
                          fontWeight: normal,
                          clr:
                              selectedState != null
                                  ? black000000Color
                                  : cubit.stateEmpty
                                  ? redE74C3CColor
                                  : lightGrey757575Color,
                          overFlow: TextOverflow.ellipsis,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color:
                              cubit.stateEmpty
                                  ? redE74C3CColor
                                  : black000000Color,
                          size: mediumFont,
                        ),
                      ),
                      if (isStateDropdownOpened)
                        BlocProvider(
                          create:
                              (context) =>
                                  getIt<CountryCubit>()
                                    ..getState(selectedCountryId),
                          child: Builder(
                            builder: (context) {
                              return Container(
                                // height: 150,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(10.0),
                                  ),
                                ),
                                child: BlocBuilder<CountryCubit, CountryState>(
                                  builder: (context, state) {
                                    if (state is StateOfCountryLoading) {
                                      return Center(
                                        child: Container(
                                          height: 30,
                                          width: 30,
                                          padding: const EdgeInsets.all(10),
                                          child:
                                              const CircularProgressIndicator(
                                                color: orangeFEBB22Color,
                                                strokeWidth: 1.0,
                                              ),
                                        ),
                                      );
                                    } else if (state is StateOfCountrySuccess) {
                                      final filteredState =
                                          state.countryResponseModel.countryList
                                              ?.where(
                                                (country) => (country.text
                                                            ?.toLowerCase() ??
                                                        "")
                                                    .contains(
                                                      searchState.toLowerCase(),
                                                    ),
                                              )
                                              .toList();
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            child: TextField(
                                              controller: searchStateController,
                                              onChanged: (value) {
                                                setState(() {
                                                  searchState = value;
                                                });
                                              },
                                              decoration: InputDecoration(
                                                fillColor: whiteFFFFFFColor,
                                                hintText: LangStrings.searchLbl(
                                                  context,
                                                ),
                                                hintStyle: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    fontWeight: normal,
                                                    fontSize: smallFont,
                                                    color: greys777777Color,
                                                  ),
                                                ),
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 0.0,
                                                      horizontal: 12.0,
                                                    ),
                                                enabledBorder:
                                                    const OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            greyWhiteE7DFDFColor,
                                                      ),
                                                    ),
                                                focusedBorder:
                                                    const OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            greyWhiteE7DFDFColor,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          ),
                                          (filteredState?.isEmpty ?? false)
                                              ? CustomText(
                                                text: LangStrings.noDataLbl(
                                                  context,
                                                ),
                                                size: mediumFont,
                                                clr: black000000Color,
                                                fontWeight: semiBold,
                                              )
                                              : SizedBox(
                                                height: 200,
                                                child: ListView.builder(
                                                  itemCount:
                                                      filteredState?.length,
                                                  shrinkWrap: true,
                                                  itemBuilder: (
                                                    BuildContext context,
                                                    int index,
                                                  ) {
                                                    final stateLabel =
                                                        filteredState?[index];
                                                    return ListTile(
                                                      dense: true,
                                                      title: CustomText(
                                                        text:
                                                            stateLabel?.text ??
                                                            "",
                                                        size: mediumFont,
                                                        clr: black000000Color,
                                                        fontWeight: normal,
                                                      ),
                                                      onTap: () {
                                                        setState(() {
                                                          selectedState =
                                                              stateLabel?.text;
                                                          isStateDropdownOpened =
                                                              false;
                                                          selectedStateId =
                                                              stateLabel?.id;
                                                        });
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                        ],
                                      );
                                    }
                                    return Text(LangStrings.noDataLbl(context));
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  BlocProvider<CountryCubit> cityWidget(cubit) {
    return BlocProvider(
      create: (context) => getIt<CountryCubit>()..getCity(selectedStateId),
      child: Builder(
        builder: (context) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: LangStrings.cityLbl(context),
                size: mediumFont,
                fontWeight: medium,
                clr: black000000Color,
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap:
                    () => setState(
                      () => isCityDropdownOpened = !isCityDropdownOpened,
                    ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          cubit.cityEmpty
                              ? redE74C3CColor
                              : greyWhiteE7DFDFColor,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(5.0),
                    color: whiteFFFFFFColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                        ),
                        dense: true,
                        leading: Icon(
                          Icons.location_searching,
                          color:
                              cubit.cityEmpty
                                  ? redE74C3CColor
                                  : lightGrey757575Color,
                        ),
                        title: CustomText(
                          text:
                              selectedCity ??
                              LangStrings.selectCityLbl(context),
                          size: mediumFont,
                          fontWeight: normal,
                          clr:
                              selectedCity != null
                                  ? black000000Color
                                  : cubit.cityEmpty
                                  ? redE74C3CColor
                                  : lightGrey757575Color,
                          overFlow: TextOverflow.ellipsis,
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios_outlined,
                          color:
                              cubit.cityEmpty
                                  ? redE74C3CColor
                                  : black000000Color,
                          size: mediumFont,
                        ),
                      ),
                      if (isCityDropdownOpened)
                        BlocProvider(
                          create:
                              (context) =>
                                  getIt<CountryCubit>()
                                    ..getCity(selectedStateId),
                          child: Builder(
                            builder: (context) {
                              return Container(
                                // height: 150,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(10.0),
                                  ),
                                ),
                                child: BlocBuilder<CountryCubit, CountryState>(
                                  builder: (context, state) {
                                    if (state is CityLoading) {
                                      return Center(
                                        child: Container(
                                          height: 30,
                                          width: 30,
                                          padding: const EdgeInsets.all(10),
                                          child:
                                              const CircularProgressIndicator(
                                                color: orangeFEBB22Color,
                                                strokeWidth: 1.0,
                                              ),
                                        ),
                                      );
                                    } else if (state is CityError) {
                                    } else if (state is CitySuccess) {
                                      final filteredCity =
                                          state.countryResponseModel.countryList
                                              ?.where(
                                                (country) => (country.text
                                                            ?.toLowerCase() ??
                                                        "")
                                                    .contains(
                                                      searchCity.toLowerCase(),
                                                    ),
                                              )
                                              .toList();
                                      return Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                            ),
                                            child: TextField(
                                              controller: searchCityController,
                                              onChanged: (value) {
                                                setState(() {
                                                  searchCity = value;
                                                });
                                              },
                                              decoration: InputDecoration(
                                                fillColor: whiteFFFFFFColor,
                                                hintText: LangStrings.searchLbl(
                                                  context,
                                                ),
                                                hintStyle: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    fontWeight: normal,
                                                    fontSize: smallFont,
                                                    color: greys777777Color,
                                                  ),
                                                ),
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 0.0,
                                                      horizontal: 12.0,
                                                    ),
                                                enabledBorder:
                                                    const OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            greyWhiteE7DFDFColor,
                                                      ),
                                                    ),
                                                focusedBorder:
                                                    const OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            greyWhiteE7DFDFColor,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          ),
                                          (filteredCity?.isEmpty ?? false)
                                              ? CustomText(
                                                text: LangStrings.noDataLbl(
                                                  context,
                                                ),
                                                size: mediumFont,
                                                clr: black000000Color,
                                                fontWeight: semiBold,
                                              )
                                              : SizedBox(
                                                height: 200,
                                                child: ListView.builder(
                                                  itemCount:
                                                      state
                                                          .countryResponseModel
                                                          .countryList
                                                          ?.length,
                                                  shrinkWrap: true,
                                                  itemBuilder: (
                                                    BuildContext context,
                                                    int index,
                                                  ) {
                                                    final cityLabel =
                                                        filteredCity?[index];
                                                    return ListTile(
                                                      dense: true,
                                                      title: CustomText(
                                                        // text: countries[index],
                                                        text:
                                                            cityLabel?.text ??
                                                            "",
                                                        size: mediumFont,
                                                        clr: black000000Color,
                                                        fontWeight: normal,
                                                      ),
                                                      onTap: () {
                                                        setState(() {
                                                          selectedCity =
                                                              cityLabel?.text;
                                                          isCityDropdownOpened =
                                                              false;
                                                          selectedCityId =
                                                              cityLabel?.id;
                                                        });
                                                      },
                                                    );
                                                  },
                                                ),
                                              ),
                                        ],
                                      );
                                    }
                                    return Text(LangStrings.noDataLbl(context));
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget buildDropdown({
    required String title,
    required String? selectedValue,
    required List<String> dropdownItems,
    required bool isOpened,
    required Function(String) onChanged,
    required Function onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: title,
          size: mediumFont,
          fontWeight: medium,
          clr: black000000Color,
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () => onTap(),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: greyWhiteE7DFDFColor, width: 1),
              borderRadius: BorderRadius.circular(5.0),
              color: whiteFFFFFFColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.only(left: 10, right: 10),
                  dense: true,
                  leading: const Icon(
                    Icons.location_searching,
                    color: lightGrey757575Color,
                  ),
                  title: CustomText(
                    text:
                        selectedValue ??
                        '${LangStrings.plzSelLbl(context)} $title',
                    size: mediumFont,
                    fontWeight: normal,
                    clr:
                        selectedValue != null
                            ? black000000Color
                            : lightGrey757575Color,
                    overFlow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: black000000Color,
                    size: mediumFont,
                  ),
                ),
                if (isOpened)
                  Container(
                    height: 150,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(10.0),
                      ),
                    ),
                    child: ListView.builder(
                      itemCount: dropdownItems.length,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          dense: true,
                          title: CustomText(
                            text: dropdownItems[index],
                            size: mediumFont,
                            clr: black000000Color,
                            fontWeight: semiBold,
                          ),
                          onTap: () => onChanged(dropdownItems[index]),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
