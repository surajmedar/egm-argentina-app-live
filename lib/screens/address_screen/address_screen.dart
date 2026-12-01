import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/models/response/address_detail_response_model.dart';
import 'package:egmfoundation/screens/address_screen/address_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/constant_files.dart';
import '../../utils/common_loader.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  void initState() {
    context.read<AddressCubit>().getAddress();
    super.initState();
  }

  initialApi() {
    context.read<AddressCubit>().getAddress();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddressCubit>();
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
      body: BlocConsumer<AddressCubit, AddressState>(
        listener: (context, state) {
          if (state is AddressSuccess) {
            CommonLoading.showSnackBar(
              context,
              LangStrings.deleteAddressMsg(context),
              SnackBarTypes.success,
            );
          }
        },
        builder: (context, state) {
          if (state is AddressLoading) {
            return const CommonLoader();
          } else if (cubit.addList?.isEmpty ?? false) {
            return noDataFoundView(context);
          } else if (state is AddressError) {
            return Center(
              child: Text(state.message ?? LangStrings.excLbl(context)),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.left,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: cubit.addList?.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: whiteFFFFFFColor,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              CustomText(
                                text: cubit.addList?[index].text ?? "",
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: normal,
                              ),
                              const Spacer(),
                              InkWell(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    RouterName.addressDetailScreen,
                                    arguments: cubit.addList?[index].id,
                                  ).then((val) {
                                    cubit.getAddress();
                                  });
                                },
                                child: CustomText(
                                  text: LangStrings.viewOnlyLbl(context),
                                  size: mediumFont,
                                  clr: blue2F80EDColor,
                                  fontWeight: normal,
                                ),
                              ),
                              const SizedBox(width: 10),
                              InkWell(
                                onTap: () {
                                  cubit
                                      .deleteAddress(cubit.addList?[index].id)
                                      .then((val) {
                                        cubit.getAddress();
                                      });
                                },
                                child: const Icon(
                                  Icons.delete_outline,
                                  color: greys9E9E9EColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: Card(
        elevation: 3,
        shadowColor: orangeFEBB22Color,
        child: ButtonWidget(
          isLoading: false,
          text: LangStrings.addAddressLbl(context),
          containerColor: orangeFEBB22Color,
          fun: () {
            Navigator.pushNamed(
              context,
              RouterName.addAddressScreen,
              arguments: AddressModel(),
            ).then((val) {
              if (context.mounted) {
                context.read<AddressCubit>().getAddress();
              }
            });
          },
          width: 150,
          height: 40,
        ),
      ),
    );
  }
}
