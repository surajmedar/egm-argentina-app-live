import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/screens/cart_screen/cart_screen.dart';
import 'package:egmfoundation/screens/event_list_screen/event_list_cubit.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/widgets/common_drawer.dart';
import 'package:egmfoundation/widgets/common_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisteredEventList extends StatefulWidget {
  const RegisteredEventList({super.key});

  @override
  State<RegisteredEventList> createState() => _RegisteredEventListState();
}

class _RegisteredEventListState extends State<RegisteredEventList> {
  @override
  void initState() {
    initialApi();
    super.initState();
  }

  initialApi() {
    context.read<EventListCubit>().getRegisteredEventsList();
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
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
               Text(LangStrings.eventRegistrationList(context),
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                    fontSize: mediumFont
                ),
              ),
              Expanded(
                child: BlocConsumer<EventListCubit, EventListState>(
                  listener: (context, state) {},
                  builder: (context, state) {
                    if (state is EventListLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: orangeFEBB22Color,
                        ),
                      );
                    } else if (cubit.registeredEventsList?.isEmpty ?? false) {
                      return noDataFoundView(context);
                    }

                    return ListView.builder(
                      itemCount: cubit.registeredEventsList?.length ?? 0,
                      itemBuilder: (BuildContext context, int index) {
                        final eventObject = cubit.registeredEventsList?[index];
                        return GestureDetector(
                          onTap: () {},
                          child: Card(
                            color: whiteFFFFFFColor,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: whiteFFFFFFColor,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(10),
                                          topRight: Radius.circular(10)),
                                      color: Colors.blueAccent,
                                    ),
                                    padding: const EdgeInsets.all(8),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        buildItemName(
                                          LangStrings.receiptNumber(context),
                                          fontWeight: mediumFont,
                                          color: Colors.white,
                                        ),
                                        const SizedBox(width: 4),
                                        buildItemName(
                                          "${eventObject?.receiptNumber ?? 0}",
                                          fontSize: mediumFont,
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8),
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            buildItemName(
                                              LangStrings.eventName(context),
                                              fontWeight: mediumFont,
                                            ),
                                            const SizedBox(width: 4),
                                            buildItemName(
                                              eventObject?.eventName ?? "NA",
                                              fontSize: mediumFont,
                                              color: Colors.blueAccent,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            buildItemName(
                                              LangStrings.numberOfParticipant(context),
                                              fontWeight: mediumFont,
                                            ),
                                            const SizedBox(width: 4),
                                            buildItemName(
                                              "${eventObject?.registrationQuantity ?? 0}",
                                              fontSize: mediumFont,
                                              color: Colors.blueAccent,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            buildItemName(
                                              "${LangStrings.emailIdLbl(context)}:",
                                              fontWeight: mediumFont,
                                            ),
                                            const SizedBox(width: 4),
                                            buildItemName(
                                              "${eventObject?.email ?? 0}",
                                              fontSize: mediumFont,
                                              color: Colors.blueAccent,
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          height: 1,
                                          color: Colors.indigo,
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                buildItemName(
                                                  LangStrings.startDate(context),
                                                  fontWeight: mediumFont,
                                                ),
                                                const SizedBox(width: 4),
                                                buildItemName(
                                                  dateAndTime(
                                                    eventObject?.eventStartDate ?? "",
                                                  ),
                                                  fontSize: mediumFont,
                                                  color: Colors.blueAccent,
                                                ),
                                              ],
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                buildItemName(
                                                  LangStrings.endDate(context),
                                                  fontWeight: mediumFont,
                                                ),
                                                const SizedBox(width: 4),
                                                buildItemName(
                                                  dateAndTime(
                                                    eventObject?.eventEndDate ?? "",
                                                  ),
                                                  fontSize: mediumFont,
                                                  color: Colors.blueAccent,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                buildItemName(
                                                  LangStrings.price(context),
                                                  fontWeight: mediumFont,
                                                ),
                                                buildItemName(
                                                  eventObject?.eventPrice
                                                          .toString() ??
                                                      "",
                                                  fontSize: mediumFont,
                                                  color: Colors.blueAccent,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 4),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                buildItemName(
                                                  LangStrings.totalPrice(context),
                                                  fontWeight: mediumFont,
                                                ),
                                                buildItemName(
                                                  eventObject?.totalPrice
                                                          .toString() ??
                                                      "",
                                                  fontSize: mediumFont,
                                                  color: Colors.blueAccent,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const Divider(
                                          height: 1,
                                          color: Colors.indigo,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            buildItemName(
                                              LangStrings.registrationStatus(context),
                                              fontWeight: mediumFont,
                                            ),
                                            const SizedBox(width: 4),
                                            buildItemName(
                                              eventObject?.registrationStatus ?? "",
                                              fontSize: mediumFont,
                                              color: Colors.blueAccent,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                      ],
                                    ),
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
