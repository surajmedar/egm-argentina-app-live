import 'dart:async';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/vbs_screen/vbs_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../common_widgets/common_widgets.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../home_screen/data/product_types.dart';
import '../widgets/button_widget.dart';
import '../widgets/custom_text.dart';

class VbsScreen extends StatefulWidget {
  const VbsScreen({super.key});

  @override
  State<VbsScreen> createState() => _VbsScreenState();
}

class _VbsScreenState extends State<VbsScreen> {
  final ScrollController _scrollController = ScrollController();
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_scrollController.hasClients) {
        final maxScrollExtent = _scrollController.position.maxScrollExtent;
        final currentScrollPosition = _scrollController.position.pixels;
        final newScrollPosition = currentScrollPosition +
            MediaQuery.of(context).size.width * 0.95 + 18;

        if (newScrollPosition >= maxScrollExtent) {
          _scrollController.animateTo(0,
              duration: const Duration(seconds: 1), curve: Curves.easeOut);
        } else {
          _scrollController.animateTo(newScrollPosition,
              duration: const Duration(seconds: 1), curve: Curves.easeOut);
        }
      }
    });
  }


  @override
  void initState() {
    super.initState();
    initialApi();
  }

  initialApi(){
    context.read<VbsCubit>().getVbs();
    _startAutoScroll();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<VbsCubit>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFFFFColor,
        automaticallyImplyLeading: false,
        toolbarHeight: 70,
        elevation: 0.0,
        flexibleSpace: AllAppBar(callBack: (){
          initialApi();
        },),
        leading: Builder(
            builder: (context) => InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: Image.asset(CommonImage.drawerImage, height: 30,),
                ))
        ),
      ),
      drawer: const CommonDrawer(),
      body: BlocConsumer<VbsCubit, VbsState>(
        listener: (BuildContext context, VbsState state) {

        },
        builder: (context, state) {
          if (state is VbsLoading) {
            return const Center(child: CircularProgressIndicator(color: orangeFEBB22Color,));
          } else if (state is VbsError) {
            return Center(
                child: Text(
                  state.message ?? LangStrings.excLbl(context),
                ));
          }
          final sliderBanners = cubit.sliderBanners ?? [];
          final vbsCategoryList = cubit.vbsCategoryList ?? [];
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: ListView.builder(
                      controller: _scrollController,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: sliderBanners.length,
                      itemBuilder: (context, index) {
                        return Container(
                          width: MediaQuery.of(context).size.width * 0.95,
                          height: 180,
                          margin: const EdgeInsets.only(left: 8, right: 10),
                          child: ClipRRect(
                            child: assetImage(
                              imgPath:
                              "${Constants.baseUrl}${sliderBanners[index].mediaPath}${sliderBanners[index].mediaUniqueName}",
                              height: 30,
                              width: 30,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 170,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: vbsCategoryList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            setState(() {
                              cubit.cubitTitle = vbsCategoryList[index].vbsCategoryTitle;
                              cubit.cubitDescription = vbsCategoryList[index].description;
                              cubit.productCategoryId = vbsCategoryList[index].productCategoryId;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.all(10),
                            child: Padding(
                              padding: const EdgeInsets.all(0.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width * 0.5,
                                    height: 110,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: assetImage(
                                        imgPath:
                                        "${Constants.baseUrl}${vbsCategoryList[index].vbsCategoryImage}",
                                        height: 30,
                                        width: 30,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  FittedBox(
                                    child: Text(
                                      vbsCategoryList[index].vbsCategoryTitle ?? "",
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.rubik(
                                        textStyle: const TextStyle(
                                          fontSize: mediumFont,
                                          fontWeight: medium,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: CustomText(
                      text: cubit.cubitTitle ?? "",
                      size: largeFont,
                      clr: redE74C3CColor,
                      fontWeight: medium,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CustomText(
                      textAlign: TextAlign.start,
                      text: cubit.cubitDescription ?? "",
                      size: smallFont,
                      clr: black000000Color,
                      fontWeight: normal,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        color: whiteFFFFFFColor,
        child: Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom),
          child: ButtonWidget(
            isLoading: false,
            text: LangStrings.buyVbsLbl(context),
            containerColor: orangeFEBB22Color,
            fun: () {
              Navigator.pushNamed(context, RouterName.allProductScreen,
                  arguments: ProductTypes(
                      title: "categoryId",
                      category: "categoryId",
                      catId: "${cubit.productCategoryId}"
                  ));
            },
            width: double.infinity,
            height: 40,
          ),
        ),
      ),
    );
  }
}