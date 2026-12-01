import 'package:egmfoundation/utils/common_loader.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'address_detail_cubit.dart';

class AddressDetailScreen extends StatefulWidget {
  final int? addressId;

  const AddressDetailScreen({super.key, this.addressId});

  @override
  State<AddressDetailScreen> createState() => _AddressDetailScreenState();
}

class _AddressDetailScreenState extends State<AddressDetailScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<AddressDetailCubit>().getAddressDetail(widget.addressId);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddressDetailCubit>();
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
      body: BlocBuilder<AddressDetailCubit, AddressDetailState>(
        builder: (context, state) {
          if (state is AddressDetailLoading) {
            return const Center(child: CommonLoader());
          }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Card(
                color: whiteFFFFFFColor,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: orangeFEBB22Color),
                    color: whiteFFFFFFColor,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            topLeft: Radius.circular(9),
                          ),
                        ),
                        child: Row(
                          children: [
                            CustomText(
                              text: LangStrings.addressLbl(context),
                              size: largeMediumFont,
                              clr: whiteFFFFFFColor,
                              fontWeight: bold,
                            ),
                            const Spacer(),
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  RouterName.addAddressScreen,
                                  arguments: cubit.addressModel,
                                ).then((val) {
                                  if (context.mounted) {
                                    context
                                        .read<AddressDetailCubit>()
                                        .getAddressDetail(widget.addressId);
                                  }
                                });
                              },
                              child: CustomText(
                                text: LangStrings.editLbl(context),
                                size: largeMediumFont,
                                clr: whiteFFFFFFColor,
                                fontWeight: semiBold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.namePlHolder(context)} : ",
                        text: cubit.addressModel?.displayName ?? "",
                        fontWeight: bold,
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.emailPlHolder(context)} : ",
                        text: cubit.addressModel?.emailId ?? "",
                        color: orangeFEBB22Color,
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.contactNumberLbl(context)} : ",
                        text: cubit.addressModel?.contactNumber ?? "",
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.addressLbl(context)} 1 : ",
                        text: cubit.addressModel?.addressLine1 ?? "",
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.addressLbl(context)} 2 : ",
                        text:
                            cubit.addressModel?.addressLine2 ??
                            LangStrings.noDataLbl(context),
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.addressLbl(context)} 3 : ",
                        text:
                            cubit.addressModel?.addressLine3 ??
                            LangStrings.noDataLbl(context),
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.cityLbl(context)} : ",
                        text: cubit.addressModel?.cityName ?? "",
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.stateLbl(context)} : ",
                        text: cubit.addressModel?.stateName ?? "",
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.countryLbl(context)} : ",
                        text: cubit.addressModel?.countryName ?? "",
                      ),
                      const SizedBox(height: 5),
                      commonRow(
                        label: "${LangStrings.postCodeLbl(context)} : ",
                        text: cubit.addressModel?.pinCode.toString() ?? "",
                      ),
                      const SizedBox(height: 5),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Padding commonRow({
    String? label,
    String? text,
    FontWeight? fontWeight,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 3, bottom: 3),
      child: Row(
        children: [
          CustomText(
            text: label ?? "",
            size: mediumFont,
            clr: black000000Color,
            fontWeight: bold,
          ),
          CustomText(
            text: text ?? "",
            size: mediumFont,
            clr: color ?? black000000Color,
            fontWeight: fontWeight ?? normal,
          ),
        ],
      ),
    );
  }
}
