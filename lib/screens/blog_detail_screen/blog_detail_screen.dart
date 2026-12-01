import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/common_diolog.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'blog_detail_cubit.dart';

class BlogDetailScreen extends StatefulWidget {
  final CustomBlogModel customBlogModel;

  const BlogDetailScreen({super.key, required this.customBlogModel});

  @override
  State<BlogDetailScreen> createState() => _BlogDetailScreenState();
}

class _BlogDetailScreenState extends State<BlogDetailScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<BlogDetailCubit>().getBlogDetail(widget.customBlogModel.id);
  }

  @override
  Widget build(BuildContext context) {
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
      body: BlocBuilder<BlogDetailCubit, BlogDetailState>(
        builder: (context, state) {
          if (state is BlogDetailLoading) {
            return const Center(
                child: CircularProgressIndicator(color: orangeFEBB22Color));
          } else if (state is BlogDetailError) {
            CommonLoading.showSnackBar(
                context, state.message ?? "", SnackBarTypes.failure);
          } else if (state is BlogDetailSuccess) {
            final data = state.blogDetail.blogModel;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Scrollbar(
                thumbVisibility: true,
                trackVisibility: true,
                thickness: 3,
                scrollbarOrientation: ScrollbarOrientation.left,
                child: SingleChildScrollView(
                  child: Container(
                    padding:
                        const EdgeInsets.only(left: 15, right: 15, top: 15),
                    decoration: const BoxDecoration(
                        color: whiteFFFFFFColor,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(15),
                            topLeft: Radius.circular(15))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.30,
                          width: double.infinity,
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: assetImage(
                                  imgPath: widget.customBlogModel.image,
                                  height: MediaQuery.of(context).size.height * 0.30,
                                  width: double.infinity,
                                  defaultImg: CommonImage.defaultImg)),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Text(
                          data?.blogTitle ?? "",
                          style: GoogleFonts.rubik(
                              textStyle:
                                  const TextStyle(color: green219653Color),
                              fontSize: smallFont,
                              fontWeight: medium),
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        Text(
                          data?.blogTitle ?? "",
                          style: GoogleFonts.rubik(
                              fontSize: largeFont, fontWeight: medium),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Text(
                              "${LangStrings.dateLbl(context)} : ",
                              style: GoogleFonts.rubik(
                                  fontSize: smallFont, fontWeight: medium),
                            ),
                            Text(
                              customDate(data?.publishDate ?? ""),
                              style: GoogleFonts.rubik(
                                  fontSize: smallFont,
                                  fontWeight: medium,
                                  color: lightGrey646464Color),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          children: [
                            Text(
                              "${LangStrings.authorLbl(context)} : ",
                              style: GoogleFonts.rubik(
                                  fontSize: smallFont, fontWeight: medium),
                            ),
                            Text(
                              data?.blogCreatorName ?? "",
                              style: GoogleFonts.rubik(
                                  fontSize: smallFont,
                                  fontWeight: medium,
                                  color: lightGrey646464Color),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        CustomText(
                          text: data?.blogContent ?? "",
                          size: extraSmallFont,
                          clr: lightGrey71717AColor,
                          fontWeight: normal,
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          return Text(
            LangStrings.noDataLbl(context),
          );
        },
      ),
    );
  }
}

class CustomBlogModel {
  final int id;
  final String image;

  CustomBlogModel({required this.id, required this.image});
}
