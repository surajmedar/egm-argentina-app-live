import 'package:egmfoundation/common_widgets/common_widgets.dart';
import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/models/response/events_list_response_model.dart';
import 'package:egmfoundation/network/constants.dart';
import 'package:egmfoundation/screens/cart_screen/cart_screen.dart';
import 'package:egmfoundation/screens/widgets/custom_text.dart';
import 'package:egmfoundation/utils/common_extension.dart';
import 'package:flutter/material.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventsList event;
  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: assetImage(
                    imgPath: "${Constants.baseUrl2}${event.mediaPath}${event.mediaUniqueName}",
                    height: 30,
                    width: 30,
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    event.eventTitle ?? "",
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: mediumFont
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        getAmount(
                          ("${event.price ?? 0.0}"),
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
                    "${LangStrings.availableQuantityLbl(context)} : ${event.availableSeats ?? 0}",
                    clr: black000000Color,
                    fontWeight: normal,
                    size: smallFont,
                  ),
                  const SizedBox(height: 4),
                  CustomText(
                    text: event.eventDescription ?? "",
                    clr: black000000Color,
                    fontWeight: normal,
                    size: smallFont,
                  ),
                ],
              ),
            ],
          ),
        )
      ),
    );
  }
}
