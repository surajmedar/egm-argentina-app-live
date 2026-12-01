import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../common_widgets/common_widgets.dart';
import '../../../constants/constant_color.dart';
import '../../../constants/constant_files.dart';
import '../../../constants/font_weight.dart';
import '../../../network/constants.dart';
import '../../../utils/router_name.dart';
import '../../../utils/user_session_manager.dart';
import '../../../widgets/common_drawer.dart';
import '../../blog_detail_screen/blog_detail_screen.dart';
import '../../cart_screen/cart_screen.dart';
import '../../widgets/custom_text.dart';
import '../home_cubit.dart';

class AllBlogScreen extends StatefulWidget {
  const AllBlogScreen({super.key});

  @override
  State<AllBlogScreen> createState() => _AllBlogScreenState();
}

class _AllBlogScreenState extends State<AllBlogScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<HomeCubit>().getBlogs(UserSessionManager.getStoreId());
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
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
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return ListView.separated(
            separatorBuilder: (context, index) => const SizedBox(
              height: 10,
            ),
            padding: const EdgeInsets.all(15),
            shrinkWrap: true,
            itemCount: cubit.blogList?.length ?? 0,
            itemBuilder: (context, index) {
              return Stack(children: [
                Card(
                  elevation: 5,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.width * 0.3,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: assetImage(
                          imgPath:
                              "${Constants.baseUrl}${cubit.blogList?[index].blogBannerImage}",
                        )),
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 0,
                  left: 0,
                  child: Container(
                    margin: const EdgeInsets.only(
                      left: 5,
                      right: 4,
                    ),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10)),
                      gradient: LinearGradient(
                        colors: [
                          Colors.black12,
                          Colors.black45,
                          Colors.black54,
                          Colors.black87,
                        ], // Define your gradient colors here
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                              text: cubit.blogList?[index].blogContent ?? "",
                              maxLine: 1,
                              overFlow: TextOverflow.ellipsis,
                              size: extraSmallFont,
                              clr: whiteFFFFFFColor,
                              fontWeight: medium),
                          CustomText(
                              textAlign: TextAlign.end,
                              text: LangStrings.readMoreLbl(context),
                              maxLine: 3,
                              overFlow: TextOverflow.ellipsis,
                              size: extraSmallFont,
                              clr: whiteFFFFFFColor,
                              fontWeight: medium),
                          const SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.date_range,
                                color: whiteFFFFFFColor,
                                size: largeMediumFont,
                              ),
                              const SizedBox(
                                width: 7,
                              ),
                              CustomText(
                                  text: customDate(
                                      cubit.blogList?[index].publishDate ?? ""),
                                  maxLine: 3,
                                  overFlow: TextOverflow.ellipsis,
                                  size: smallFont,
                                  clr: whiteFFFFFFColor,
                                  fontWeight: medium),
                              const Spacer(),
                              InkWell(
                                onTap: () {
                                  Navigator.pushNamed(
                                      context, RouterName.blogDetailScreen,
                                      arguments: CustomBlogModel(
                                          id: cubit.blogList?[index].blogId ??
                                              0,
                                          image:
                                              "${Constants.baseUrl}${cubit.blogList?[index].blogBannerImage}"));
                                },
                                child: Container(
                                  width: 90,
                                  height: 25,
                                  decoration: BoxDecoration(
                                      gradient: commonRedGradient(),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Center(
                                    child: Text(
                                      LangStrings.viewMoreLbl(context),
                                      style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                          fontWeight: semiBold,
                                          fontSize: extraSmallFont,
                                          color: whiteFFFFFFColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ]);
            },
          );
        },
      ),
    );
  }
}
