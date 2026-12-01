import 'dart:io';
import 'dart:math';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/utils/manage_permission_handler.dart';
import 'package:intl/intl.dart';
import 'package:egmfoundation/utils/router_name.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

getAmount(String amount) {
  return "${UserSessionManager.getCurrencySymbol()}$amount";
}

extension StringExtension on String {
  String stripHtml() => replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
}

calculateVal(double amount, int quantity){
  final a = amount * quantity;
  return a;
}

compareVal(a, b){
  var c = a < b;
  return c;
}

String generateRandomString(int length) {
  const String chars = '0123456789';
  Random random = Random();
  return String.fromCharCodes(Iterable.generate(
    length, (_) => chars.codeUnitAt(random.nextInt(chars.length)),
  ));
}
void selectedSection(String mimeTypeName,
    String mediaUniqueName,
    BuildContext context) {
  switch(mimeTypeName){
    case "video/mp4" || "video/mpeg":
      Navigator.pushNamed(
          context,
          RouterName
              .commonVideo,
          arguments: mediaUniqueName);
      break;
    case "application/pdf":
      Navigator.pushNamed(
          context,
          RouterName
              .myLearnViewPdf,
          arguments: mediaUniqueName);
      break;
    case "audio/mpeg":
      Navigator.pushNamed(
          context,
          RouterName
              .commonAudio,
          arguments: mediaUniqueName);
      break;
  }
}

String getFileName(String fileName) {
  try {
    return fileName.split('/').last;
  } catch (e) {
    return "";
  }
}



Future<Tuple2<String, bool>> downloadFile(String url, String filename) async {
  bool hasPermission = await ManagePermissionHandler.requestStoragePermission();
  if (hasPermission == false) {
    return const Tuple2("Allow storage permission", false);
  }

  // Determine the directory path
  String appDir = Platform.isAndroid
      ? "/storage/emulated/0/Download"
      : (await getApplicationDocumentsDirectory()).path;

  Directory newDir = Directory(appDir);
  if (!(await newDir.exists())) {
    await newDir.create(recursive: true);
  }

  File file = File('$appDir/$filename');
  if (await file.exists()) {
    return Tuple2(file.path, true);
  }

  try {
    HttpClient httpClient = HttpClient();
    HttpClientRequest request = await httpClient.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();

    if (response.statusCode != 200) {
      return Tuple2("Download failed with status: ${response.statusCode}", false);
    }

    var bytes = await consolidateHttpClientResponseBytes(response);
    await file.writeAsBytes(bytes);

    return Tuple2(file.path, false);
  } catch (e) {
    return Tuple2("Error: ${e.toString()}", false);
  }
}


Future<bool> alreadyDownloadedFile(String url, String filename) async {
  String? appDir;
  if (Platform.isAndroid) {
    appDir = "/storage/emulated/0/Download";
  } else {
    appDir = (await getApplicationDocumentsDirectory()).path;
  }
  appDir = '$appDir/egm';
  File file = File('$appDir/$filename');
  bool alreadyDownloaded = await file.exists();
  if (alreadyDownloaded) {
    return true;
  } else {
    return false;
  }
}

bool isAllReadyPurchase(int isDigital, bool isBuy){
  return ((isDigital != 2) && isBuy);
}

String dateAndTime(String lastDateTime) {
  if(lastDateTime != ""){
    DateTime dateTime = DateTime.parse(lastDateTime);
    String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);

    return formattedDate;
  }
  return lastDateTime;
}

bool showAmount(double mrp, double sale) {
  return mrp > sale;
}

String generateCustomId() {
  final now = DateTime.now();
  final String month = now.month.toString().padLeft(2, '0');
  final String year = now.year.toString();
  final random = Random();
  final int randomNumber = random.nextInt(900000) + 100000;

  return 'ER$month$year-$randomNumber';
}