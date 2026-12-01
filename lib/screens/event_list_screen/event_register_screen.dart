import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/models/request/save_event_data_request_model.dart';
import 'package:egmfoundation/models/response/events_list_response_model.dart';
import 'package:egmfoundation/screens/cart_screen/cart_screen.dart';
import 'package:egmfoundation/screens/event_list_screen/event_list_cubit.dart';
import 'package:egmfoundation/screens/widgets/button_widget.dart';
import 'package:egmfoundation/screens/widgets/custom_text_field.dart';
import 'package:egmfoundation/widgets/common_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum PhoneField { user, paster }

class EventRegisterScreen extends StatefulWidget {
  final EventsList event;

  const EventRegisterScreen({super.key, required this.event});

  @override
  State<EventRegisterScreen> createState() => _EventRegisterScreenState();
}

class _EventRegisterScreenState extends State<EventRegisterScreen> {
  TextEditingController eventNameController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController numberOfChildrenController = TextEditingController();
  TextEditingController pasterNameController = TextEditingController();
  TextEditingController pasterEmailController = TextEditingController();
  TextEditingController pasterPhoneController = TextEditingController();
  TextEditingController pasterAddressController = TextEditingController();
  TextEditingController numberOfParticipantController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController totalPriceController = TextEditingController();

  List<TextEditingController> participantNameController = [];
  List<TextEditingController> participantEmailController = [];
  List<TextEditingController> participantPhoneController = [];
  List<TextEditingController> participantAddressController = [];

  @override
  void initState() {
    final cubit = context.read<EventListCubit>();
    priceController.text = widget.event.price.toString();
    initializeControllers(cubit.participantCount);
    cubit.initializeParticipantValidationLists(cubit.participantCount);
    cubit.getPhoneCode();
    super.initState();
  }

  void initializeControllers(int count) {
    participantNameController = List.generate(
      count,
      (_) => TextEditingController(),
    );
    participantEmailController = List.generate(
      count,
      (_) => TextEditingController(),
    );
    participantPhoneController = List.generate(
      count,
      (_) => TextEditingController(),
    );
    participantAddressController = List.generate(
      count,
      (_) => TextEditingController(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventListCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(callBack: () {}),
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
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<EventListCubit, EventListState>(
            listener: (context, state) {
              if (state is EventAddedSuccess) {
                CommonLoading.showSnackBar(
                  context,
                  LangStrings.dataAddLbl(context),
                  SnackBarTypes.success,
                );
                Navigator.pop(context);
              } else if (state is EventListError) {
                CommonLoading.showSnackBar(
                  context,
                  state.message ?? '',
                  SnackBarTypes.failure,
                );
                Navigator.pop(context);
              } else if (state is EventListParticipantCount) {
                initializeControllers(cubit.participantCount);
                cubit.initializeParticipantValidationLists(
                  cubit.participantCount,
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  _buildEventSection(cubit),
                  const SizedBox(height: 20),
                  if (cubit.participantCount != 0) ...[
                     Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        LangStrings.participants(context),
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: mediumFont,
                        ),
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cubit.participantCount,
                      itemBuilder:
                          (context, index) =>
                              _buildParticipantSection(index, cubit),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context, cubit),
    );
  }

  Widget _buildEventSection(EventListCubit cubit) {
    return Column(
      children: [
        CustomTextField(
          suffix: false,
          obSecure: false,
          readonly: true,
          type: "",
          hintText: widget.event.eventTitle ?? "",
          textController: eventNameController,
          prefix: false,
          errorColor: "".isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "",
          hintText: LangStrings.enterTheNameLbl(context),
          textController: nameController,
          prefix: false,
          errorColor: cubit.nameValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "email",
          hintText: LangStrings.emailEmptyVali(context),
          textController: emailController,
          prefix: false,
          errorColor: cubit.emailValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => _showPhoneCodeDialog(cubit, PhoneField.user),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 13.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: greyWhiteE7DFDFColor),
                  borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                ),
                child: Text(
                  cubit.phoneNumberCode,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _buildTextField(
                phoneController,
                LangStrings.contactNumberLbl(context),
                "number",
                "",
                cubit.phoneValidation,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "",
          hintText: LangStrings.enterTheAddressLbl(context),
          textController: addressController,
          prefix: false,
          errorColor: cubit.addressValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "number",
          hintText: LangStrings.numberOfChildrenVali(context),
          textController: numberOfChildrenController,
          prefix: false,
          errorColor: cubit.numberOfChildrenValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "",
          hintText: LangStrings.pasterNameVali(context),
          textController: pasterNameController,
          prefix: false,
          errorColor: cubit.pasterNameValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "email",
          hintText: LangStrings.pasterEmailVali(context),
          textController: pasterEmailController,
          prefix: false,
          errorColor: cubit.pasterEmailValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => _showPhoneCodeDialog(cubit, PhoneField.paster),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 13.0,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: greyWhiteE7DFDFColor),
                  borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                ),
                child: Text(
                  cubit.pasterPhoneNumberCode,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _buildTextField(
                pasterPhoneController,
                LangStrings.pasterPhoneVali(context),
                "number",
                "",
                cubit.pasterPhoneValidation,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "",
          hintText: LangStrings.pasterAddressVali(context),
          textController: pasterAddressController,
          prefix: false,
          errorColor: cubit.pasterAddressValidation?.isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          type: "number",
          hintText: LangStrings.numberOfParticipantVali(context),
          textController: numberOfParticipantController,
          prefix: false,
          errorColor: cubit.numberOfParticipantValidation?.isNotEmpty,
          onTap: (val) {
            cubit.getTotalPrice(
              priceController.text,
              numberOfParticipantController.text,
            );
          },
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          readonly: true,
          type: "",
          hintText: LangStrings.price(context),
          textController: priceController,
          prefix: false,
          errorColor: "".isNotEmpty,
        ),
        const SizedBox(height: 10),
        CustomTextField(
          suffix: false,
          obSecure: false,
          readonly: true,
          type: "",
          hintText: LangStrings.totalPrice(context),
          textController: cubit.textTotalPrice(totalPriceController),
          prefix: false,
          errorColor: "".isNotEmpty,
        ),
      ],
    );
  }

  Widget _buildParticipantSection(int index, EventListCubit cubit) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            "${index + 1}",
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        CustomTextField(
          hintText: LangStrings.participantNameVali(context),
          textController: participantNameController[index],
          errorColor:
              (index < cubit.participantNameValidationList.length)
                  ? cubit.participantNameValidationList[index]?.isNotEmpty
                  : false,
          type: '',
          suffix: false,
          prefix: false,
        ),
        CustomTextField(
          hintText: LangStrings.participantEmailVali(context),
          textController: participantEmailController[index],
          type: "email",
          errorColor:
              (index < cubit.participantEmailValidationList.length)
                  ? cubit.participantEmailValidationList[index]?.isNotEmpty
                  : false,
          suffix: false,
          prefix: false,
        ),
        _buildTextField(
          participantPhoneController[index],
          LangStrings.participantPhoneVali(context),
          "number",
          "",
          (index < cubit.participantPhoneValidationList.length)
              ? cubit.participantPhoneValidationList[index]
              : null,
        ),
        CustomTextField(
          hintText: LangStrings.participantAddressVali(context),
          textController: participantAddressController[index],
          errorColor:
              (index < cubit.participantAddressValidationList.length)
                  ? cubit.participantAddressValidationList[index]?.isNotEmpty
                  : false,
          suffix: false,
          prefix: false,
          type: '',
        ),
      ],
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hint,
    String type,
    String prefixIcon,
    String? errorColor,
  ) {
    return CustomNumberField(
      suffix: false,
      obSecure: false,
      type: type,
      maxLength: 10,
      hintText: hint,
      textController: controller,
      prefix: false,
      errorColor: errorColor?.isNotEmpty,
    );
  }

  Future<void> _showPhoneCodeDialog(
    EventListCubit cubit,
    PhoneField phoneField,
  ) async {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: SizedBox(
            height: 500,
            child:
                cubit.phoneCodeList?.isEmpty ?? true
                    ? Text(LangStrings.noDataLbl(context))
                    : ListView.builder(
                      shrinkWrap: true,
                      itemCount: cubit.phoneCodeList?.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(cubit.phoneCodeList![index].text ?? ""),
                          onTap: () {
                            if (phoneField == PhoneField.user) {
                              cubit.selectedPhoneNumberCode(
                                cubit.phoneCodeList![index].id ?? "",
                              );
                            } else {
                              cubit.selectedPasterPhoneNumberCode(
                                cubit.phoneCodeList![index].id ?? "",
                              );
                            }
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

  Widget _buildBottomNavigationBar(BuildContext context, EventListCubit cubit) {
    return BlocBuilder<EventListCubit, EventListState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(10),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: ButtonWidget(
                isLoading: state is EventListLoading,
                text: LangStrings.saveLbl(context),
                containerColor: orangeFEBB22Color,
                fun: () => _onSaveButtonPressed(context, cubit),
                width: double.infinity,
                height: 40,
              ),
            ),
          ),
        );
      },
    );
  }

  void _onSaveButtonPressed(BuildContext context, EventListCubit cubit) async {
    final isValid = await cubit.eventValidations(
      context,
      name: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      address: addressController.text,
      numberOfChildren: numberOfChildrenController.text,
      pasterName: pasterNameController.text,
      pasterEmail: pasterEmailController.text,
      pasterPhone: pasterPhoneController.text,
      pasterAddress: pasterAddressController.text,
      numberOfParticipant: numberOfParticipantController.text,
      participantName: participantNameController,
      participantEmail: participantEmailController,
      participantPhone: participantPhoneController,
      participantAddress: participantAddressController,
    );

    if (isValid) {
      List<ParticipantJsonListModel> participantJsonList = [];
      participantJsonList = List.generate(cubit.participantCount, (i) {
        return ParticipantJsonListModel(
          participantId: 0,
          eventRegistrationId: 0,
          eventId: widget.event.eventId,
          fullName: participantNameController[i].text,
          email: participantEmailController[i].text.trim(),
          address: participantAddressController[i].text,
          countryPhoneCode: cubit.phoneNumberCode,
          contactNumber: participantPhoneController[i].text.trim(),
          dataProcess: 2,
        );
      });

      if (context.mounted) {
        FocusScope.of(context).unfocus();
        cubit.saveEvent(
          context,
          eventId: widget.event.eventId ?? 0,
          name: nameController.text,
          email: emailController.text,
          phone: phoneController.text,
          address: addressController.text,
          numberOfChildren: numberOfChildrenController.text,
          pasterName: pasterNameController.text,
          pasterEmail: pasterEmailController.text,
          pasterPhone: pasterPhoneController.text,
          pasterAddress: pasterAddressController.text,
          numberOfParticipant: numberOfParticipantController.text,
          price: priceController.text,
          totalPrice: totalPriceController.text,
          participantJsonList: participantJsonList,
        );
      }
    }
  }
}
