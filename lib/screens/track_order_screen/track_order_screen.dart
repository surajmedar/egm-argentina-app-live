import 'package:flutter/material.dart';
import '../../constants/constant_color.dart';
import '../../constants/constant_files.dart';
import '../../constants/font_weight.dart';
import '../../widgets/common_drawer.dart';
import '../cart_screen/cart_screen.dart';
import '../widgets/custom_text.dart';

class TrackOrderScreen extends StatefulWidget {
  const TrackOrderScreen({super.key});

  @override
  State<TrackOrderScreen> createState() => _TrackOrderScreenState();
}

class _TrackOrderScreenState extends State<TrackOrderScreen> {

  List<TrackCustomClass> trackList = [
    TrackCustomClass(
        icon: const Icon(Icons.shopping_bag_outlined, color: whiteFFFFFFColor,),
        title: "Order placed",
        subTitle: "1 July 2024",
        trailIcon: const Icon(Icons.check_circle_outline)
    ),
    TrackCustomClass(
        icon: const Icon(Icons.backpack_outlined, color: whiteFFFFFFColor,),
        title: "Product packing",
        subTitle: "1 July 2024",
        trailIcon: const Icon(Icons.check_circle_outline)
    ),
    TrackCustomClass(
        icon: const Icon(Icons.fire_truck, color: whiteFFFFFFColor,),
        title: "Ready for shipment",
        subTitle: "1 July 2024",
        trailIcon: const Icon(Icons.check_circle_outline)
    ),
    TrackCustomClass(
        icon: const Icon(Icons.fire_truck_outlined, color: whiteFFFFFFColor,),
        title: "On the way",
        subTitle: "1 July 2024",
        trailIcon: const Icon(Icons.check_circle_outline)
    ),
    TrackCustomClass(
        icon: const Icon(Icons.card_giftcard, color: whiteFFFFFFColor,),
        title: "Product drop",
        subTitle: "1 July 2024",
        trailIcon: const Icon(Icons.check_circle_outline)
    ),
    TrackCustomClass(
        icon: const Icon(Icons.favorite, color: whiteFFFFFFColor,),
        title: "Delivered",
        subTitle: "1 July 2024",
        trailIcon: const Icon(Icons.check_circle_outline)
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: whiteFFFFFFColor,
          automaticallyImplyLeading: false,
          toolbarHeight: 70,
          elevation: 0.0,
          flexibleSpace: AllAppBar(callBack: (){},),
          leading:  Builder(
              builder: (context) => InkWell(
                  onTap: () => Scaffold.of(context).openDrawer(),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 15.0),
                    child: Image.asset(CommonImage.drawerImage, height: 30,),
                  ))
          ),
        ),
        drawer: const CommonDrawer(),
        body: ListView.separated(
          padding: const EdgeInsets.all(15.0),
          separatorBuilder: (context, index) => const SizedBox(
            height: 10,
          ),
          shrinkWrap: true,
          itemCount: trackList.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: orangeFEBB22Color)),
              child: Row(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle, color: orangeFEBB22Color),
                      child: trackList[index].icon,),
                  const SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: trackList[index].title ?? "",
                        size: mediumFont,
                        fontWeight: bold,
                        clr: grey585858Color,
                      ),
                      CustomText(
                        text: trackList[index].subTitle ?? "",
                        size: smallFont,
                        fontWeight: medium,
                        clr: grey585858Color,
                      )
                    ],
                  ),
                  const Spacer(),
                  trackList[index].trailIcon ?? const Icon(Icons.error_outline)
                ],
              ),
            );
          },
        ));
  }
}

class TrackCustomClass{
  final Icon? icon;
  final String? title;
  final String? subTitle;
  final Icon? trailIcon;
  TrackCustomClass({
    this.icon,
    this.title,
    this.subTitle,
    this.trailIcon,
  });
}
