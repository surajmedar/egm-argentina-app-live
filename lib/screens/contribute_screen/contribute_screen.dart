import 'package:egmfoundation/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../utils/common_loader.dart';
import '../../utils/router_name.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';
import 'contribute_cubit.dart';

class ContributeScreen extends StatefulWidget {
  const ContributeScreen({super.key});

  @override
  State<ContributeScreen> createState() => _ContributeScreenState();
}

class _ContributeScreenState extends State<ContributeScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<ContributeCubit>().getContribute();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ContributeCubit>();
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
            builder: (context) => InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Image.asset(
                    Assets.images.pngs.menuBar.path,
                    height: 30,
                  ),
                ))),
      ),
      drawer: const CommonDrawer(),
      body: BlocBuilder<ContributeCubit, ContributeState>(
        builder: (context, state) {
          if (state is ContributeLoading) {
            return const CommonLoader();
          } else if (cubit.contributeList?.isEmpty ?? false) {
            return noDataFoundView(context);
          } else if (state is ContributeError) {
            return Center(
                child: Text(
              state.message ?? LangStrings.excLbl(context),
            ));
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.right,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: cubit.contributeList?.length,
                itemBuilder: (context, index) {
                  final contribute =  cubit.contributeList?[index];

                  return Card(
                    color: whiteFFFFFFColor,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          contributionRow(cubit, "${LangStrings.namePlHolder(context)} : ",
                              contribute?.name ?? ""),
                          contributionRow(cubit, "${LangStrings.emailPlHolder(context)} : ",
                              contribute?.email ?? ""),
                          contributionRow(cubit, "${LangStrings.contactNumberLbl(context)} : ",
                              contribute?.contactNumber ?? ""),
                          contributionRow(cubit, "${LangStrings.addressLbl(context)} : ",
                              contribute?.address ?? ""),
                          contributionRow(cubit, "${LangStrings.churchNameLbl(context)} : ",
                              contribute?.churchName ?? ""),
                          Visibility(
                            visible: isVisibilityRow(contribute?.volunteerDescription ?? ""),
                            child: contributionRow(
                                cubit,
                                "${LangStrings.volDescLbl(context)} : ",
                                contribute?.volunteerDescription ??
                                    ""),
                          ),
                          Visibility(
                            visible: isVisibilityRow(contribute?.publisherDescription ?? ""),
                              child: contributionRow(
                                  cubit,
                                  "${LangStrings.pubDescLbl(context)} : ",
                                  contribute?.publisherDescription ??
                                      "")),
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
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        color: whiteFFFFFFColor,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: ButtonWidget(
              isLoading: false,
              text: LangStrings.contributeLbl(context),
              containerColor: orangeFEBB22Color,
              fun: () {
                Navigator.pushNamed(context, RouterName.contributeSave).then((val){
                  initialApi();
                });
              },
              width: double.infinity,
              height: 40,
            ),
          ),
        ),
      ),
    );
  }

  Row contributionRow(
      ContributeCubit cubit, String label, String value) {
    return Row(
      children: [
        CustomText(
            text: label, size: mediumFont, clr: blue56CCF2Color, fontWeight: semiBold),
        Flexible(
          child: CustomText(
              text: value,
              size: smallFont,
              clr: black000000Color,
              fontWeight: semiBold,
              overFlow: TextOverflow.ellipsis),
        ),
      ],
    );
  }

  bool isVisibilityRow(String val) {
    return val != "" ? true : false;
  }
}
