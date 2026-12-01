import 'package:egmfoundation/constants/constant_files.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../common_widgets/common_widgets.dart';
import '../../../constants/constant_color.dart';
import '../../../constants/font_weight.dart';
import '../../../network/constants.dart';
import '../../../utils/router_name.dart';
import '../../../utils/user_session_manager.dart';
import '../../blog_detail_screen/blog_detail_screen.dart';
import '../../widgets/custom_text.dart';
import '../home_cubit.dart';

class BlogWidget extends StatefulWidget {
  const BlogWidget({
    super.key,
  });

  @override
  State<BlogWidget> createState() => _BlogWidgetState();
}

class _BlogWidgetState extends State<BlogWidget> {
  @override
  void initState() {
    context.read<HomeCubit>().getBlogs(UserSessionManager.getStoreId());
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return BlocBuilder<HomeCubit, HomeState>(
  builder: (context, state) {
    return Visibility(
      visible: true,
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.25,
        child: ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemCount: cubit.blogList?.length ?? 0,
          itemBuilder:(context, index) {
            return Stack(
              children: [
                Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: MediaQuery.of(context).size.height * 0.25,
                  margin: const EdgeInsets.only(left: 8, right: 10),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: assetImage(
                          imgPath: "${Constants.baseUrl}${cubit.blogList?[index].blogBannerImage}",
                          height: 30,
                          width: 30
                      )
                  ),
                ),
                Positioned(
                    bottom: 0,
                    right: 0,
                    left: 0,
                    child: Container(
                      margin: const EdgeInsets.only(left: 8, right: 10,),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
                        gradient: LinearGradient(
                          colors: [Colors.black12,Colors.black45,Colors.black54,Colors.black87,], // Define your gradient colors here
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
                                maxLine: 3,
                                overFlow: TextOverflow.ellipsis,
                                size: mediumFont,
                                clr: whiteFFFFFFColor,
                                fontWeight: medium),
                            GestureDetector(
                              onTap: (){},
                              child: CustomText(
                              textAlign: TextAlign.end,
                                text: LangStrings.readMoreLbl(context),
                                maxLine: 3,
                                overFlow: TextOverflow.ellipsis,
                                size: mediumFont,
                                clr: whiteFFFFFFColor,
                                fontWeight: medium),),
                            const SizedBox(height: 4,),
                            Row(
                              children: [
                                const Icon(Icons.date_range,color: whiteFFFFFFColor,size: mediumFont,),
                                const SizedBox(width: 7,),
                                CustomText(
                                    text: customDate(cubit.blogList?[index].publishDate ?? ""),
                                    maxLine: 3,
                                    overFlow: TextOverflow.ellipsis,
                                    size: smallFont,
                                    clr: whiteFFFFFFColor,
                                    fontWeight: medium),
                                const Spacer(),
                                InkWell(
                                  onTap: (){
                                    Navigator.pushNamed(context, RouterName.blogDetailScreen, arguments:
                                    CustomBlogModel(
                                        id: cubit.blogList?[index].blogId ?? 0,
                                        image: "${Constants.baseUrl}${cubit.blogList?[index].blogBannerImage}"
                                    )
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4.0),
                                    decoration: BoxDecoration(
                                      gradient: commonRedGradient(),
                                        borderRadius: BorderRadius.circular(5)),
                                    child: Center(
                                      child: Text(
                                        LangStrings.viewMoreLbl(context),
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            fontWeight: semiBold,
                                            fontSize: smallFont,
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
              ]
            );
          },
        ),
      ),
    );
  },
);
  }
}