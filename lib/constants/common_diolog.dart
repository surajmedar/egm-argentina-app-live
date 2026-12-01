import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

enum SnackBarTypes {
  success, failure, warning;
}

class CommonLoading {
  static showSnackBar(
      BuildContext context, String message, SnackBarTypes snackBarTypes) {
    showTopSnackBar(
      Overlay.of(context),
      snackBarTypes == SnackBarTypes.failure
          ? CustomSnackBar.error(
        message: message,
        textAlign: TextAlign.start,
        icon: Container(),
        textStyle: const TextStyle(
            fontSize: largeMediumFont,
            color: Colors.white,
            fontWeight: FontWeight.normal),
      )
          : snackBarTypes == SnackBarTypes.warning
          ? CustomSnackBar.info(
        message: message,
        textAlign: TextAlign.start,
        icon: Container(),
        textStyle: const TextStyle(
            fontSize: largeMediumFont,
            color: Colors.white,
            fontWeight: FontWeight.normal),
      )
          : CustomSnackBar.success(
        message: message,
        textAlign: TextAlign.start,
        icon: Container(),
        textStyle: const TextStyle(
            fontSize: largeMediumFont,
            color: Colors.white,
            fontWeight: FontWeight.normal),
      ),
      displayDuration: const Duration(seconds: 2),
      dismissType: DismissType.onTap,
      padding: const EdgeInsets.all(16),
      dismissDirection: [DismissDirection.up],
    );
  }
}