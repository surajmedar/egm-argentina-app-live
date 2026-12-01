import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../constants/constant_color.dart';
import '../../../constants/constant_files.dart';
import '../../../network/constants.dart';
import '../../../utils/router_name.dart';
import '../../../widgets/common_drawer.dart';
import '../../../widgets/common_widget.dart';
import '../../cart_screen/cart_screen.dart';
import '../../home_screen/data/product_types.dart';
import '../../home_screen/home_cubit.dart';

class AllStoreScreen extends StatefulWidget {
  const AllStoreScreen({super.key});

  @override
  State<AllStoreScreen> createState() => _AllStoreScreenState();
}

class _AllStoreScreenState extends State<AllStoreScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<HomeCubit>().getCategories();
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
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: orangeFEBB22Color,
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Scrollbar(
              thumbVisibility: true,
              trackVisibility: true,
              thickness: 3,
              scrollbarOrientation: ScrollbarOrientation.left,
              child: GridView.builder(
                itemCount: cubit.categoryList?.length ?? 0,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: (){
                      Navigator.pushNamed(
                          context, RouterName.allProductScreen,
                          arguments: ProductTypes(
                              title:
                              cubit.categoryList?[index].categoryName ??
                                  "",
                              category: "categoryId",
                              catId:
                              "${cubit.categoryList?[index].categoryId ?? "0"}"));
                    },
                    child: Card(
                      color: whiteFFFFFFColor,
                      child: Container(
                        height: 150,
                        width: 200,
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
                                child: buildImageStack(context,
                                    "${Constants.baseUrl}${cubit.categoryList?[index].categoryImage}",
                                    () {
                                  Navigator.pushNamed(
                                      context, RouterName.allProductScreen,
                                      arguments: ProductTypes(
                                          title:
                                              cubit.categoryList?[index].categoryName ??
                                                  "",
                                          category: "categoryId",
                                          catId:
                                              "${cubit.categoryList?[index].categoryId ?? "0"}"));
                                }),
                              ),
                            const SizedBox(
                              height: 12,
                            ),
                              buildItemName(
                                  "${cubit.categoryList?[index].categoryName}"),
                            ],
                          ),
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
}
