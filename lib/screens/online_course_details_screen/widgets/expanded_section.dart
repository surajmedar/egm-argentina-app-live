import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';
import '../../../constants/constant_color.dart';
import '../../widgets/custom_text.dart';

class ExpandableSectionWidget extends StatefulWidget {
  final String title;
  final List<Widget> children;
  final bool isInitiallyExpanded;

  const ExpandableSectionWidget({
    required this.title,
    required this.children,
    this.isInitiallyExpanded = false,
    Key? key,
  }) : super(key: key);

  @override
  ExpandableSectionWidgetState createState() => ExpandableSectionWidgetState();
}

class ExpandableSectionWidgetState extends State<ExpandableSectionWidget> {
  late bool isExpanded;

  @override
  void initState() {
    super.initState();
    isExpanded = widget.isInitiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              border: Border.all(color: lightGreyBFBFBFColor),
            ),
            child: Row(
              children: [
                CustomText(
                  text: widget.title,
                  size: mediumFont,
                  clr: black000000Color,
                  fontWeight: FontWeight.w500,
                ),
                const Spacer(),
                Icon(isExpanded ? Icons.arrow_drop_up : Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.children,
            ),
          ),
      ],
    );
  }
}