import 'dart:io';

import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/online_course_details_screen/online_course_detail_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../models/request/digital_course_request_model.dart';
import '../../utils/common_extension.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';

class OnlineCourseDetailsScreen extends StatefulWidget {
  final int? id;

  const OnlineCourseDetailsScreen({super.key, this.id});

  @override
  State<OnlineCourseDetailsScreen> createState() =>
      _OnlineCourseDetailsScreenState();
}

class _OnlineCourseDetailsScreenState extends State<OnlineCourseDetailsScreen> {
  late bool module = false;
  late bool skill = false;
  late bool session = false;
  int? moduleIndex;
  int? skillIndex;
  int? randomAbcId;

  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<OnlineCourseDetailCubit>().getCourseDetail(widget.id);
    context.read<OnlineCourseDetailCubit>().getCourseModuleList(widget.id);
    context.read<OnlineCourseDetailCubit>().getCourseSkillList(widget.id);
    context.read<OnlineCourseDetailCubit>().getCourseSessionList(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnlineCourseDetailCubit>();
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
                      CommonImage.drawerImage,
                      height: 30,
                    ),
                  ))),
        ),
        drawer: const CommonDrawer(),
        body: BlocConsumer<OnlineCourseDetailCubit, OnlineCourseDetailState>(
          listener: (context, state) {
            if (state is OnlineCourseDetailAchieve) {
              CommonLoading.showSnackBar(context, LangStrings.orderPurchSccLbl(context),
                  SnackBarTypes.success);
              Navigator.popAndPushNamed(context, RouterName.myCourseListScreen);
            }
          },
          builder: (context, state) {
            if (state is OnlineCourseDetailLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: orangeFEBB22Color,
                ),
              );
            }
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const SizedBox(height: 10,),
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: assetImage(
                              imgPath:
                                  "${Constants.baseUrl}${cubit.courseModel?.mediaPath}${cubit.courseModel?.mediaUniqueName}",
                              height: 20,
                              width: 20,
                              defaultImg: CommonImage.defaultImg)),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText(
                        text: cubit.courseModel?.courseName ?? "",
                        size: largeMediumFont,
                        clr: black000000Color,
                        fontWeight: FontWeight.w500),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        FittedBox(
                          child: Text(
                            getAmount(
                                cubit.courseModel?.salePrice.toString() ?? ""),
                            style: GoogleFonts.rubik(
                              color: redE74C3CColor,
                              textStyle: const TextStyle(
                                  fontSize: mediumFont, fontWeight: medium),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        showAmount(cubit.courseModel?.mrpPrice ?? 0.0,
                                cubit.courseModel?.salePrice ?? 0.0)
                            ? FittedBox(
                                child: Text.rich(
                                TextSpan(
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: getAmount(cubit
                                              .courseModel?.mrpPrice
                                              .toString() ??
                                          ""),
                                      style: const TextStyle(
                                        fontSize: mediumFont,
                                        color: Colors.grey,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                  ],
                                ),
                              ))
                            : Container(),
                        Text(
                          "(${LangStrings.inclusiveOfAllTexesLbl(context)})",
                          style: const TextStyle(
                              color: Colors.grey,
                              fontSize: extraSmallFont,
                              fontWeight: normal,
                              fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        CustomText(
                            text: "${LangStrings.trainerNameLbl(context)} : ",
                            size: mediumFont,
                            clr: black000000Color,
                            fontWeight: FontWeight.w500),
                        CustomText(
                            text: cubit.courseModel?.instructorName ?? "",
                            size: mediumFont,
                            clr: redE74C3CColor,
                            fontWeight: FontWeight.w500),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomText(
                        text: cubit.courseModel?.courseDescription ?? "",
                        size: mediumFont,
                        clr: black000000Color,
                        fontWeight: FontWeight.normal),
                    InkWell(
                      onTap: () {
                        setState(() {
                          skill = !skill;
                        });
                      },
                      child: Container(
                        color: whiteFFFFFFColor,
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          child: Row(
                            children: [
                              CustomText(
                                text: LangStrings.skillLearn(context),
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: FontWeight.w500,
                              ),
                              const Spacer(),
                              Icon(
                                skill
                                    ? Icons.arrow_drop_up
                                    : Icons.arrow_drop_down,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (skill)
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: cubit.courseSkillList?.length ?? 0,
                        itemBuilder: (BuildContext context, int index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                skillIndex = (skillIndex ==
                                        cubit.courseSkillList?[index].skillId)
                                    ? null
                                    : cubit.courseSkillList?[index].skillId;
                              });
                            },
                            child: Column(
                              children: [
                                Container(
                                  color: whiteFFFFFFColor,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.check,
                                          color: redE74C3CColor,
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        CustomText(
                                          text: cubit.courseSkillList?[index]
                                                  .skillName ??
                                              "",
                                          clr: black000000Color,
                                          fontWeight: semiBold,
                                          size: smallFont,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    const SizedBox(
                      height: 10,
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          module = !module;
                        });
                      },
                      child: Container(
                        color: whiteFFFFFFColor,
                        child: Container(
                          padding: const EdgeInsets.all(7),
                          child: Row(
                            children: [
                              CustomText(
                                text: LangStrings.whatLearn(context),
                                size: mediumFont,
                                clr: black000000Color,
                                fontWeight: FontWeight.w500,
                              ),
                              const Spacer(),
                              Icon(
                                module
                                    ? Icons.arrow_drop_up
                                    : Icons.arrow_drop_down,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (module)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: cubit.courseModuleList?.length ?? 0,
                        itemBuilder: (BuildContext context, int moduleInd) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                moduleIndex = (moduleIndex ==
                                        cubit.courseModuleList?[moduleInd]
                                            .moduleId)
                                    ? null
                                    : cubit
                                        .courseModuleList?[moduleInd].moduleId;
                                randomAbcId =
                                    cubit.courseModuleList?[moduleInd].moduleId;
                              });
                            },
                            child: Column(
                              children: [
                                Container(
                                  color: whiteFFFFFFColor,
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Row(
                                      children: [
                                        CustomText(
                                          text: cubit
                                                  .courseModuleList?[moduleInd]
                                                  .moduleName ??
                                              "",
                                          clr: black000000Color,
                                          fontWeight: semiBold,
                                          size: smallFont,
                                        ),
                                        const Spacer(),
                                        Icon(
                                          moduleIndex ==
                                                  cubit
                                                      .courseModuleList?[
                                                          moduleInd]
                                                      .moduleId
                                              ? Icons.arrow_drop_up
                                              : Icons.arrow_drop_down,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                if (moduleIndex ==
                                    cubit.courseModuleList?[moduleInd].moduleId)
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: cubit.courseSessionList
                                            ?.where((item) =>
                                                item.moduleId == randomAbcId)
                                            .length ??
                                        0,
                                    itemBuilder:
                                        (BuildContext context, int sesIndex) {
                                      var filteredList = cubit.courseSessionList
                                          ?.where((item) =>
                                              item.moduleId == randomAbcId)
                                          .toList();
                                      return Column(
                                        children: [
                                          Container(
                                            color: whiteFFFFFFColor,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Row(
                                                children: [
                                                  CustomText(
                                                    text: "${sesIndex + 1})",
                                                    clr: black000000Color,
                                                    fontWeight: semiBold,
                                                    size: extraSmallFont,
                                                  ),
                                                  const SizedBox(
                                                    width: 10,
                                                  ),
                                                  CustomText(
                                                    text:
                                                        filteredList?[sesIndex]
                                                                .sessionName ??
                                                            "",
                                                    clr: black000000Color,
                                                    fontWeight: normal,
                                                    size: smallFont,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                  ],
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
              child: Row(
                children: [
                  BlocBuilder<OnlineCourseDetailCubit, OnlineCourseDetailState>(
                    builder: (context, state) {
                      return CustomText(
                        text: getAmount(
                            cubit.courseModel?.salePrice.toString() ?? ""),
                        size: mediumFont,
                        clr: orangeFEBB22Color,
                        fontWeight: FontWeight.w600,
                      );
                    },
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      cubit.courseModel?.courseTypeId == 2
                          ? cubit.saveOnlineCourseInAppPurchase(
                              productIds: [cubit.courseModel?.courseCode ?? ""],
                              paymentId: Platform.isAndroid ? 3 : 4,
                              price: cubit.courseModel?.salePrice,
                              mrpPrice: cubit.courseModel?.mrpPrice,
                              course: DigitalCourseList(
                                courseId: cubit.courseModel?.courseId,
                                quantity: cubit.courseModel?.quantity,
                                mrpPrice: cubit.courseModel?.mrpPrice?.toInt(),
                                salePrice:
                                    cubit.courseModel?.salePrice?.toInt(),
                                courseName:
                                    cubit.courseModel?.courseName.toString(),
                                discountPrice:
                                    cubit.courseModel?.discountPrice?.toInt(),
                                taxPrice: 0,
                                shippingPrice:
                                    cubit.courseModel?.shippingPrice?.toInt(),
                                totalPrice:
                                    cubit.courseModel?.mrpPrice?.toInt(),
                                dataProcess: 2,
                              ),
                            )
                          : Navigator.pushNamed(
                              context, RouterName.onlineCourseCheckoutScreen,
                              arguments: cubit.courseModel);
                    },
                    child: Container(
                      width: 140,
                      height: 40,
                      decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFF0000),
                              Color(0xFFFF7878),
                              Color(0xFFFF0000),
                              Color(0xFFFF7878),
                              Color(0xFFFF0000),
                            ], // Adjust the colors to match your image
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          color: redF15151Color,
                          borderRadius: BorderRadius.circular(10)),
                      child: Center(
                        child: Text(
                          LangStrings.purchaseLbl(context),
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontWeight: bold,
                              fontSize: largeMediumFont,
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
        ));
  }

}
