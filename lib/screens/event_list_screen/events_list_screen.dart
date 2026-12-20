import 'package:egmfoundation/common_widgets/common_widgets.dart';
import 'package:egmfoundation/constants/common_diolog.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/network/constants.dart' show Constants;
import 'package:egmfoundation/screens/cart_screen/cart_screen.dart';
import 'package:egmfoundation/screens/event_list_screen/event_list_cubit.dart';
import 'package:egmfoundation/screens/widgets/custom_text.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/widgets/common_drawer.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class EventsListScreen extends StatefulWidget {
  const EventsListScreen({super.key});

  @override
  State<EventsListScreen> createState() => _EventsListScreenState();
}

class _EventsListScreenState extends State<EventsListScreen> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<EventListCubit>().getEventsList();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventListCubit>();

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
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  LangStrings.eventLbl(context),
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: mediumFont
                  ),
                ),
              ),
              Expanded(
                child: BlocConsumer<EventListCubit, EventListState>(
                  listener: (context, state) {
                    if (state is EventListError) {
                      CommonLoading.showSnackBar(
                        context,
                        LangStrings.orderPurchSccLbl(context),
                        SnackBarTypes.failure,
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is EventListLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: orangeFEBB22Color,
                        ),
                      );
                    } else if (cubit.eventList?.isEmpty ?? false) {
                      return noDataFoundView(context);
                    }

                    return ListView.builder(
                      itemCount: cubit.eventList?.length ?? 0,
                      itemBuilder: (BuildContext context, int index) {
                        final eventObject = cubit.eventList?[index];
                        return GestureDetector(
                          onTap: () {
                          },
                          child: Card(
                            color: whiteFFFFFFColor,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: whiteFFFFFFColor,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: 100,
                                        height: 100,
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(5),
                                          child: assetImage(
                                            imgPath:
                                                "${Constants.baseUrl2}${eventObject?.mediaPath}${eventObject?.mediaUniqueName}",
                                            height: 30,
                                            width: 30,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            buildItemName(
                                              eventObject?.eventTitle ?? "",
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Text(
                                                  getAmount(
                                                    ("${eventObject?.price ?? 0.0}"),
                                                  ),
                                                  style: const TextStyle(
                                                    fontSize: mediumFont,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  "(${LangStrings.inclusiveOfAllTexesLbl(context)})",
                                                  style: const TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: extraSmallFont,
                                                    fontWeight: normal,
                                                    fontStyle: FontStyle.italic,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            CustomText(
                                              text:
                                                  "${LangStrings.availableQuantityLbl(context)} : ${eventObject?.availableSeats ?? 0}",
                                              clr: black000000Color,
                                              fontWeight: normal,
                                              size: smallFont,
                                            ),
                                            const SizedBox(height: 12),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            RouterName.eventRegisterScreen,
                                            arguments: eventObject,
                                          ).then((val) {
                                            initialApi();
                                          });
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.all(8),
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFFFF0000),
                                                Color(0xFFFF7878),
                                                Color(0xFFFF0000),
                                                Color(0xFFFF7878),
                                                Color(0xFFFF0000),
                                              ],
                                              // Adjust the colors to match your image
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            color: redF15151Color,
                                            borderRadius:
                                            BorderRadius.circular(10),
                                          ),
                                          child: Center(
                                            child: Text(
                                              LangStrings.registerLbl(
                                                context,
                                              ).toUpperCase(),
                                              style: GoogleFonts.poppins(
                                                textStyle: const TextStyle(
                                                  fontWeight: normal,
                                                  fontSize: smallFont,
                                                  color: whiteFFFFFFColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            RouterName.eventListDetailsScreen,
                                            arguments: eventObject,
                                          ).then((val) {
                                            initialApi();
                                          });
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.all(8),
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFFFF0000),
                                                Color(0xFFFF7878),
                                                Color(0xFFFF0000),
                                                Color(0xFFFF7878),
                                                Color(0xFFFF0000),
                                              ],
                                              // Adjust the colors to match your image
                                              begin: Alignment.centerLeft,
                                              end: Alignment.centerRight,
                                            ),
                                            color: redF15151Color,
                                            borderRadius:
                                            BorderRadius.circular(10),
                                          ),
                                          child: Center(
                                            child: Text(
                                              LangStrings.details(context).toUpperCase(),
                                              style: GoogleFonts.poppins(
                                                textStyle: const TextStyle(
                                                  fontWeight: normal,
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
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
