import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/utils/common_loader.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_filex/open_filex.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../network/constants.dart';
import '../../utils/common_extension.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'my_learn_course_cubit.dart';

class MyLearnCourseDetails extends StatefulWidget {
  final int? courseId;

  const MyLearnCourseDetails({super.key, this.courseId});

  @override
  State<MyLearnCourseDetails> createState() => _MyLearnCourseDetailsState();
}

class _MyLearnCourseDetailsState extends State<MyLearnCourseDetails> {
  bool isLoader = false;

  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<MyLearnCourseCubit>().getCourseModuleList(widget.courseId);
    context.read<MyLearnCourseCubit>().getCourseSessionList(widget.courseId);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyLearnCourseCubit>();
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
      body: BlocBuilder<MyLearnCourseCubit, MyLearnCourseState>(
        builder: (context, state) {
          if (state is MyLearnCourseLoading) {
            return const CommonLoader();
          } else if (cubit.courseModuleList?.isEmpty ?? false) {
            return noDataFoundView(context);
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                ListView.separated(
                  padding: const EdgeInsets.all(15),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cubit.courseModuleList?.length ?? 0,
                  separatorBuilder:
                      (context, index) => const SizedBox(height: 10),
                  itemBuilder: (BuildContext context, int moduleInd) {
                    return Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: whiteFFFFFFColor,
                            border: Border.all(color: orangeFEBB22Color),
                          ),
                          child: InkWell(
                            onTap: () {
                              cubit.selectedModule(
                                cubit.courseModuleList?[moduleInd].moduleId ??
                                    0,
                              );
                            },
                            child: Row(
                              children: [
                                CustomText(
                                  text:
                                      cubit
                                          .courseModuleList?[moduleInd]
                                          .moduleName ??
                                      "",
                                  clr: black000000Color,
                                  fontWeight: semiBold,
                                  size: smallFont,
                                ),
                                const Spacer(),
                                Icon(
                                  cubit.randomAbcId ==
                                          cubit
                                              .courseModuleList?[moduleInd]
                                              .moduleId
                                      ? Icons.arrow_drop_up
                                      : Icons.arrow_drop_down,
                                ),
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                          visible:
                              cubit.randomAbcId ==
                                      cubit
                                          .courseModuleList?[moduleInd]
                                          .moduleId
                                  ? true
                                  : false,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                                cubit.courseSessionList
                                    ?.where(
                                      (item) =>
                                          item.moduleId == cubit.randomAbcId,
                                    )
                                    .length ??
                                0,
                            itemBuilder: (BuildContext context, int sesIndex) {
                              var filteredList =
                                  cubit.courseSessionList
                                      ?.where(
                                        (item) =>
                                            item.moduleId == cubit.randomAbcId,
                                      )
                                      .toList();
                              return Column(
                                children: [
                                  Container(
                                    color: whiteFFFFFFColor,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: InkWell(
                                        onTap: () {
                                          cubit.selectedSession(
                                            filteredList?[sesIndex].sessionId ??
                                                0,
                                          );
                                          context
                                              .read<MyLearnCourseCubit>()
                                              .getCourseSessionContentList(
                                                filteredList?[sesIndex]
                                                    .sessionId,
                                              );
                                        },
                                        child: Row(
                                          children: [
                                            CustomText(
                                              text: "${sesIndex + 1})",
                                              clr: black000000Color,
                                              fontWeight: semiBold,
                                              size: extraSmallFont,
                                            ),
                                            const SizedBox(width: 10),
                                            CustomText(
                                              text:
                                                  filteredList?[sesIndex]
                                                      .sessionName ??
                                                  "",
                                              clr: black000000Color,
                                              fontWeight: normal,
                                              size: smallFont,
                                            ),
                                            const Spacer(),
                                            Icon(
                                              cubit.sessionIndex ==
                                                      filteredList?[sesIndex]
                                                          .sessionId
                                                  ? Icons.arrow_drop_up
                                                  : Icons.arrow_drop_down,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                    visible:
                                        cubit.sessionIndex ==
                                                filteredList?[sesIndex]
                                                    .sessionId
                                            ? true
                                            : false,
                                    child: ListView.separated(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      separatorBuilder:
                                          (BuildContext context, int index) =>
                                              const SizedBox(height: 5),
                                      itemCount:
                                          cubit.contentList
                                              ?.where(
                                                (item) =>
                                                    item.sessionId ==
                                                    cubit.sessionIndex,
                                              )
                                              .length ??
                                          0,
                                      itemBuilder: (
                                        BuildContext context,
                                        int contentIndex,
                                      ) {
                                        var contentList =
                                            cubit.contentList
                                                ?.where(
                                                  (item) =>
                                                      item.sessionId ==
                                                      cubit.sessionIndex,
                                                )
                                                .toList();
                                        return Container(
                                          decoration: BoxDecoration(
                                            color: whiteFFFFFFColor,
                                            border: Border.all(
                                              color: green95BF47Color,
                                            ),
                                          ),
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  CustomText(
                                                    text:
                                                        "${LangStrings.contentNameLbl(context)} : ",
                                                    clr: black000000Color,
                                                    fontWeight: semiBold,
                                                    size: smallFont,
                                                  ),
                                                  CustomText(
                                                    text:
                                                        contentList?[contentIndex]
                                                            .contentName ??
                                                        "",
                                                    clr: black000000Color,
                                                    fontWeight: normal,
                                                    size: smallFont,
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  CustomText(
                                                    text:
                                                        "${LangStrings.descLbl(context)} : ",
                                                    clr: black000000Color,
                                                    fontWeight: semiBold,
                                                    size: smallFont,
                                                  ),
                                                  CustomText(
                                                    text:
                                                        contentList?[contentIndex]
                                                            .contentDescription ??
                                                        "",
                                                    clr: black000000Color,
                                                    fontWeight: normal,
                                                    size: smallFont,
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 5),
                                              Row(
                                                children: [
                                                  CustomText(
                                                    text:
                                                        "${LangStrings.viewOnlyLbl(context)} : ",
                                                    clr: black000000Color,
                                                    fontWeight: semiBold,
                                                    size: smallFont,
                                                  ),
                                                  const Spacer(),
                                                  InkWell(
                                                    onTap: () {
                                                      if (contentList?[contentIndex]
                                                              .mimeTypeName ==
                                                          "image/jpeg") {
                                                        showDialog(
                                                          context: context,
                                                          builder: (
                                                            BuildContext
                                                            context,
                                                          ) {
                                                            return AlertDialog(
                                                              contentPadding:
                                                                  EdgeInsets
                                                                      .zero,
                                                              content: Stack(
                                                                children: [
                                                                  Image.network(
                                                                    "${Constants.baseUrl2}${contentList?[contentIndex].mediaUniqueName}",
                                                                    fit:
                                                                        BoxFit
                                                                            .contain,
                                                                  ),
                                                                  Positioned(
                                                                    top: 8,
                                                                    right: 8,
                                                                    child: GestureDetector(
                                                                      onTap: () {
                                                                        Navigator.of(
                                                                          context,
                                                                        ).pop();
                                                                      },
                                                                      child: const Icon(
                                                                        Icons
                                                                            .close,
                                                                        color:
                                                                            Colors.white,
                                                                        size:
                                                                            doubleExtraLargeFont,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          },
                                                        );
                                                      } else {
                                                        selectedSection(
                                                          contentList?[contentIndex]
                                                                  .mimeTypeName
                                                                  ?.toLowerCase() ??
                                                              "",
                                                          "${Constants.baseUrl2}${contentList?[contentIndex].mediaUniqueName}",
                                                          context,
                                                        );
                                                      }
                                                    },
                                                    child: const Icon(
                                                      Icons
                                                          .remove_red_eye_outlined,
                                                      size: largeFont,
                                                      color: orangeFEBB22Color,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 5),
                                              Visibility(
                                                visible:
                                                    contentList?[contentIndex]
                                                        .allowDownload ??
                                                    false,
                                                child: InkWell(
                                                  onTap: () {
                                                    setState(() {
                                                      isLoader = true;
                                                    });
                                                    downloadFile(
                                                      "${Constants.baseUrl2}${contentList?[contentIndex].mediaUniqueName}",
                                                      contentList?[contentIndex]
                                                              .contentName ??
                                                          "",
                                                    ).then((value) async {
                                                      setState(() {
                                                        isLoader = false;
                                                      });
                                                      if (value.value2 ==
                                                          true) {
                                                        await OpenFilex.open(
                                                          value.value1,
                                                        );
                                                      } else {
                                                        if (context.mounted) {
                                                          CommonLoading.showSnackBar(
                                                            context,
                                                            LangStrings.allowStoragePermission(
                                                              context,
                                                            ),
                                                            SnackBarTypes
                                                                .failure,
                                                          );
                                                        }
                                                      }
                                                    });
                                                  },
                                                  child: const Icon(
                                                    Icons
                                                        .download_for_offline_outlined,
                                                    color: whiteFFFFFFColor,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );
                            },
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
    );
  }
}
