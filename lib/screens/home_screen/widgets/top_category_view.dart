import 'package:egmfoundation/screens/home_screen/data/product_types.dart';
import 'package:egmfoundation/screens/home_screen/home_cubit.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../constants/constant_color.dart';
import '../../../constants/constant_files.dart';
import '../../../network/constants.dart';

class TopCategoryView extends StatefulWidget {
  final String? title;
  final String? subTitle;
  final Function callBack;

  const TopCategoryView(
      {Key? key, this.title, this.subTitle, required this.callBack})
      : super(key: key);

  @override
  State<TopCategoryView> createState() => _TopCategoryViewState();
}

class _TopCategoryViewState extends State<TopCategoryView> {

  @override
  void initState() {
    context.read<HomeCubit>().getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Visibility(
          visible: cubit.categoryList?.isEmpty ?? false ? false : true,
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0),
            child: Column(
              children: [
                commonRow(
                    leftName: widget.title,
                    rightName: LangStrings.viewLbl(context),
                    callBack: widget.callBack),
                const SizedBox(
                  height: 14,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.24,
                  child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cubit.categoryList?.length ?? 0,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      childAspectRatio: 1.1,
                    ),
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: (){
                          Navigator.pushNamed(context, RouterName.allProductScreen,
                              arguments: ProductTypes(
                                  title: cubit.categoryList?[index].categoryName ?? "",
                                  category: "categoryId",
                                  catId: "${cubit.categoryList?[index].categoryId ?? "0"}"
                              ));
                        },
                        child: Card(
                          color: whiteFFFFFFColor,
                          child: Container(
                            height: MediaQuery.of(context).size.height * 0.20,
                            width: MediaQuery.of(context).size.width * 0.24,
                            decoration: BoxDecoration(
                              color: whiteFFFFFFColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: buildImageStack(
                                      context,
                                      "${Constants.baseUrl}${cubit.categoryList?[index].categoryImage}",
                                        (){
                                          Navigator.pushNamed(context, RouterName.allProductScreen,
                                              arguments: ProductTypes(
                                                  title: cubit.categoryList?[index].categoryName ?? "",
                                                  category: "categoryId",
                                                  catId: "${cubit.categoryList?[index].categoryId ?? "0"}"
                                              ));
                                        }
                                    ),
                                  ),
                                 const SizedBox(height: 8,),
                                  buildItemName("${cubit.categoryList?[index].categoryName}"),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
