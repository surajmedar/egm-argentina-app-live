import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../network/constants.dart';
import '../../utils/common_loader.dart';
import '../../utils/router_name.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'my_learn_cubit.dart';

class MyLearnScreen extends StatefulWidget {
  const MyLearnScreen({super.key});

  @override
  State<MyLearnScreen> createState() => _MyLearnScreenState();
}

class _MyLearnScreenState extends State<MyLearnScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi(){
    context.read<MyLearnCubit>().getCourseData();
    context.read<MyLearnCubit>().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MyLearnCubit>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, val) {
        if (!didPop) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RouterName.landingScreen,
                (route) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFFFFColor,
          automaticallyImplyLeading: false,
          toolbarHeight: 70,
          elevation: 0.0,
          flexibleSpace: AllAppBar(
            callBack: (){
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
        body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              TabBar(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white, // Selected label text color
                unselectedLabelColor: Colors.black,
                tabs: [
                  Tab(
                    child: Text(
                        LangStrings.myProdLbl(context),
                      style: const TextStyle(
                        fontSize: mediumFont,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ),
                  Tab(
                    child: Text(
                      LangStrings.myCourseLbl(context),
                      style: const TextStyle(
                        fontSize: mediumFont,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    BlocBuilder<MyLearnCubit, MyLearnState>(
                      builder: (context, state) {
                        if (state is MyLearnLoading) {
                          return const CommonLoader();
                        } else if(cubit.allProductList?.isEmpty ?? false){
                          return noDataFoundView(context);
                        }
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Scrollbar(
                            thumbVisibility: true,
                            trackVisibility: true,
                            thickness: 3,
                            scrollbarOrientation: ScrollbarOrientation.left,
                            child: ListView.builder(
                              padding: const EdgeInsets.all(7),
                              itemCount: cubit.allProductList?.length ?? 0,
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                    onTap: () {
                                      Navigator.pushNamed(
                                          context, RouterName.myLearnDetailScreen,
                                          arguments: cubit.allProductList?[index].contentList);
                                    },
                                    child: Card(
                                      color: whiteFFFFFFColor,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 100,
                                              width: 100,
                                              child: assetImage(
                                                  imgPath: "${Constants.baseUrl}"
                                                      "${cubit.allProductList?[index].mediaPath}"
                                                      "${cubit.allProductList?[index].mediaUniqueName}",
                                                  width: 20,
                                                  height: 20),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  CustomText(
                                                      text: cubit
                                                              .allProductList?[index]
                                                              .productName ??
                                                          "",
                                                      size: mediumFont,
                                                      clr: black000000Color,
                                                      fontWeight: semiBold),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  CustomText(
                                                      text: cubit
                                                              .allProductList?[index]
                                                              .productName ??
                                                          "",
                                                      size: smallFont,
                                                      clr: greys777777Color,
                                                      fontWeight: semiBold),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ));
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    BlocBuilder<MyLearnCubit, MyLearnState>(
                      builder: (context, state) {
                        if (state is MyLearnLoading) {
                          return const CommonLoader();
                        }else if(cubit.listCourse?.isEmpty ?? false){
                          return noDataFoundView(context);
                        }
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Scrollbar(
                            thumbVisibility: true,
                            trackVisibility: true,
                            thickness: 3,
                            scrollbarOrientation: ScrollbarOrientation.left,
                            child: ListView.builder(
                              itemCount: cubit.listCourse?.length,
                              itemBuilder: (BuildContext context, int index) {
                                return InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                        context, RouterName.myLearnCourseDetails,
                                        arguments: cubit.listCourse?[index].courseId);
                                  },
                                  child: Card(
                                    color: whiteFFFFFFColor,
                                    margin: const EdgeInsets.only(
                                        right: 10, left: 10, top: 10),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                                height: 100,
                                                width: 100,
                                                child: assetImage(
                                                    imgPath:
                                                        "${Constants.baseUrl}${cubit.listCourse?[index].mediaPath}${cubit.listCourse?[index].mediaUniqueName}",
                                                    width: 20,
                                                    height: 20)),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text(
                                                      cubit.listCourse?[index]
                                                              .courseName ??
                                                          "",
                                                      overflow: TextOverflow.ellipsis,
                                                      style: GoogleFonts.rubik(
                                                        color: black000000Color,
                                                        textStyle: const TextStyle(
                                                            fontSize: mediumFont,
                                                            fontWeight: medium),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 10,
                                                  ),
                                                  Text(
                                                    cubit.listCourse?[index]
                                                            .courseDescription ??
                                                        "",
                                                    overflow: TextOverflow.ellipsis,
                                                    style: GoogleFonts.rubik(
                                                      color: greys777777Color,
                                                      textStyle: const TextStyle(
                                                          fontSize: smallFont,
                                                          fontWeight: medium),
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 30,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                              Icons
                                                                  .contact_page_outlined,
                                                              color:
                                                                  lightGrey71717AColor,
                                                              size: 15),
                                                          Text(
                                                            cubit.listCourse?[index]
                                                                    .moduleCount
                                                                    .toString() ??
                                                                "",
                                                            style: GoogleFonts.rubik(
                                                              textStyle: const TextStyle(
                                                                  fontSize: mediumFont,
                                                                  fontWeight: medium,
                                                                  color:
                                                                      orangeFEBB22Color),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                              Icons
                                                                  .contact_page_outlined,
                                                              color:
                                                                  lightGrey71717AColor,
                                                              size: 15),
                                                          Text(
                                                            cubit.listCourse?[index]
                                                                    .sessionCount
                                                                    .toString() ??
                                                                "",
                                                            style: GoogleFonts.rubik(
                                                              textStyle: const TextStyle(
                                                                  fontSize: mediumFont,
                                                                  fontWeight: medium,
                                                                  color:
                                                                      orangeFEBB22Color),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                              Icons
                                                                  .contact_page_outlined,
                                                              color:
                                                                  lightGrey71717AColor,
                                                              size: 15),
                                                          Text(
                                                            cubit.listCourse?[index]
                                                                    .questionCount
                                                                    .toString() ??
                                                                "",
                                                            style: GoogleFonts.rubik(
                                                              textStyle: const TextStyle(
                                                                  fontSize: mediumFont,
                                                                  fontWeight: medium,
                                                                  color:
                                                                      orangeFEBB22Color),
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            )
                                          ]),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
