import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../utils/common_loader.dart';
import '../../utils/router_name.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import 'online_course_cubit.dart';

class OnlineCourseScreen extends StatefulWidget {
  const OnlineCourseScreen({super.key});

  @override
  State<OnlineCourseScreen> createState() => _OnlineCourseScreenState();
}

class _OnlineCourseScreenState extends State<OnlineCourseScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<OnlineCourseCubit>().getOnlineCourse();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnlineCourseCubit>();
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
      body: BlocBuilder<OnlineCourseCubit, OnlineCourseState>(
        builder: (context, state) {
          if (state is OnlineCourseLoading) {
            return const CommonLoader();
          } else if (cubit.listCourse?.isEmpty ?? false) {
            return noDataFoundView(context);
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.left,
              child: GridView.builder(
                itemCount: cubit.listCourse?.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                          context, RouterName.onlineCourseDetailScreen,
                          arguments: cubit.listCourse?[index].courseId);
                    },
                    child: Center(
                      child: Card(
                        color: whiteFFFFFFColor,
                        margin:
                            const EdgeInsets.only(right: 10, left: 10, top: 10),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: whiteFFFFFFColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          alignment: Alignment.center,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: AspectRatio(
                                    aspectRatio: 10.0,
                                    child: ClipRRect(
                                        borderRadius: BorderRadius.circular(5),
                                        child: assetImage(
                                          imgPath:
                                              "${Constants.baseUrl}${cubit.listCourse?[index].mediaPath}${cubit.listCourse?[index].mediaUniqueName}",
                                        )),
                                  ),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                FittedBox(
                                  child: Text(
                                    cubit.listCourse?[index].courseName ?? "",
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.rubik(
                                      color: orangeFEBB22Color,
                                      textStyle: const TextStyle(
                                          fontSize: mediumFont, fontWeight: medium),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    FittedBox(
                                      child: Text(
                                        getAmount(cubit
                                                .listCourse?[index].salePrice
                                                .toString() ??
                                            ""),
                                        style: GoogleFonts.rubik(
                                          color: redE74C3CColor,
                                          textStyle: const TextStyle(
                                              fontSize: smallFont, fontWeight: medium),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    showAmount(
                                            cubit.listCourse?[index].mrpPrice ??
                                                0.0,
                                            cubit.listCourse?[index]
                                                    .salePrice ??
                                                0.0)
                                        ? FittedBox(
                                            child: Text.rich(
                                            TextSpan(
                                              children: <TextSpan>[
                                                TextSpan(
                                                  text: getAmount(cubit
                                                          .listCourse?[index]
                                                          .mrpPrice
                                                          .toString() ??
                                                      ""),
                                                  style: const TextStyle(
                                                    fontSize: extraSmallFont,
                                                    color: Colors.grey,
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ))
                                        : Container()
                                  ],
                                ),
                                // const Spacer(),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.contact_page_outlined,
                                        color: lightGrey71717AColor, size: 15),
                                    Text(
                                      cubit.listCourse?[index].moduleCount
                                              .toString() ??
                                          "",
                                      style: GoogleFonts.rubik(
                                        textStyle: const TextStyle(
                                            fontSize: mediumFont,
                                            fontWeight: medium,
                                            color: orangeFEBB22Color),
                                      ),
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.contact_page_outlined,
                                        color: lightGrey71717AColor, size: 15),
                                    Text(
                                      cubit.listCourse?[index].sessionCount
                                              .toString() ??
                                          "",
                                      style: GoogleFonts.rubik(
                                        textStyle: const TextStyle(
                                            fontSize: mediumFont,
                                            fontWeight: medium,
                                            color: orangeFEBB22Color),
                                      ),
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.contact_page_outlined,
                                        color: lightGrey71717AColor, size: 15),
                                    Text(
                                      cubit.listCourse?[index].questionCount
                                              .toString() ??
                                          "",
                                      style: GoogleFonts.rubik(
                                        textStyle: const TextStyle(
                                            fontSize: mediumFont,
                                            fontWeight: medium,
                                            color: orangeFEBB22Color),
                                      ),
                                    ),
                                  ],
                                )
                              ]),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  bool showAmount(double mrp, double sale) {
    return mrp > sale;
  }
}
