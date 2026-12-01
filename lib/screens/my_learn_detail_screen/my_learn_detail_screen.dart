import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:flutter/material.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../models/response/product_response_model.dart';
import '../../network/constants.dart';
import '../../utils/common_extension.dart';
import '../../widgets/common_drawer.dart';
import '../../widgets/common_widget.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';
import 'package:open_filex/open_filex.dart';

class MyLearnDetailScreen extends StatefulWidget {
  final List<ContentList>? contentList;

  const MyLearnDetailScreen({super.key, this.contentList});

  @override
  State<MyLearnDetailScreen> createState() => _MyLearnDetailScreenState();
}

class _MyLearnDetailScreenState extends State<MyLearnDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final contentList = widget.contentList;
    return Scaffold(
      appBar: _buildAppBar(context),
      drawer: const CommonDrawer(),
      body:
          contentList == null || contentList.isEmpty
              ? noDataFoundView(context)
              : _buildContentList(contentList),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: whiteFFFFFFColor,
      automaticallyImplyLeading: false,
      toolbarHeight: 70,
      elevation: 0.0,
      flexibleSpace: AllAppBar(callBack: () {}),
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
    );
  }

  Widget _buildContentList(List<dynamic> contentList) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scrollbar(
        thumbVisibility: true,
        trackVisibility: true,
        thickness: 3,
        scrollbarOrientation: ScrollbarOrientation.left,
        child: ListView.builder(
          padding: const EdgeInsets.all(7),
          itemCount: contentList.length,
          itemBuilder: (BuildContext context, int index) {
            final data = contentList[index];
            return MyLearningProductView(data: data);
          },
        ),
      ),
    );
  }
}

class MyLearningProductView extends StatefulWidget {
  final ContentList? data;

  const MyLearningProductView({super.key, this.data});

  @override
  State<MyLearningProductView> createState() => _MyLearningProductViewState();
}

class _MyLearningProductViewState extends State<MyLearningProductView> {
  late bool isAlreadyDownloaded;
  bool isLoader = false;

  @override
  void initState() {
    super.initState();
    isAlreadyDownloaded = false;
    _checkIfAlreadyDownloaded();
  }

  void _checkIfAlreadyDownloaded() {
    final fileName = widget.data?.mediaUniqueName ?? "";
    alreadyDownloadedFile(fileName, getFileName(fileName)).then((value) {
      setState(() {
        isAlreadyDownloaded = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: whiteFFFFFFColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10),
                topLeft: Radius.circular(10),
              ),
            ),
            child: Row(
              children: [
                CustomText(
                  text: widget.data?.contentDescription ?? "",
                  size: mediumFont,
                  clr: whiteFFFFFFColor,
                  fontWeight: semiBold,
                ),
                const Spacer(),
                InkWell(
                  child: const Icon(
                    Icons.remove_red_eye_outlined,
                    color: whiteFFFFFFColor,
                  ),
                  onTap: () {
                    if (widget.data?.mimeTypeName == "image/jpeg") {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            contentPadding: EdgeInsets.zero,
                            content: Stack(
                              children: [
                                Image.network(
                                  "${Constants.baseUrl2}${widget.data?.mediaUniqueName}",
                                  fit: BoxFit.contain,
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: const Icon(
                                      Icons.close,
                                      color: Colors.white,
                                      size: doubleExtraLargeFont,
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
                        widget.data?.mimeTypeName ?? "",
                        "${Constants.baseUrl2}${widget.data?.mediaUniqueName}",
                        context,
                      );
                    }
                  },
                ),
                Visibility(
                  visible: widget.data?.allowDownload ?? false,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          isLoader = true;
                        });
                        downloadFile(
                          "${Constants.baseUrl2}${widget.data?.mediaUniqueName}",
                          widget.data?.mediaUniqueName ?? "",
                        ).then((value) async {
                          setState(() {
                            isLoader = false;
                          });
                          if (value.value2 == true) {
                            await OpenFilex.open(value.value1);
                          } else {
                            if (context.mounted) {
                              CommonLoading.showSnackBar(
                                context,
                                LangStrings.allowStoragePermission(context),
                                SnackBarTypes.failure,
                              );
                            }
                          }
                        });
                      },
                      child:
                          isLoader
                              ? const SizedBox(
                                height: 15,
                                width: 15,
                                child: CircularProgressIndicator(),
                              )
                              : const Icon(
                                Icons.download_for_offline_outlined,
                                color: whiteFFFFFFColor,
                              ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
