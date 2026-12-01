import 'dart:io';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../constants/common_diolog.dart';
import '../../../models/response/donation_response_model.dart';
import '../../../utils/common_extension.dart';

class DonationReceiptView extends StatefulWidget {
  final DonationList donation;

  const DonationReceiptView({super.key, required this.donation});

  @override
  State<DonationReceiptView> createState() => _DonationReceiptViewState();
}

class _DonationReceiptViewState extends State<DonationReceiptView> {
  late Future<String> pdfFuture;
  late String pdfFilePath;

  @override
  void initState() {
    super.initState();
    pdfFuture = _createPdf(widget.donation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Donation Receipt"),
        actions: [
          TextButton(
            onPressed: () => downloadPrint(),
            child: const Text(
              "Print",
              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: mediumFont,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: FutureBuilder<String>(
        future: pdfFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error loading PDF: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Failed to load PDF"));
          }

          pdfFilePath = snapshot.data!;
          return PDFView(
            filePath: pdfFilePath,
            enableSwipe: true,
            swipeHorizontal: true,
            autoSpacing: false,
            pageFling: true,
            pageSnap: true,
            preventLinkNavigation: false,
          );
        },
      ),
    );
  }

  Future<void> downloadPrint() async {
    if (pdfFilePath.isEmpty) return;

    if (mounted) {
      CommonLoading.showSnackBar(
        context,
        "File Downloaded successfully",
        SnackBarTypes.success,
      );
    }
  }

  Future<String> _createPdf(DonationList donation) async {
    final pdf = pw.Document();

    // Load fonts
    final regularFont = pw.Font.ttf(
        (await rootBundle.load('assets/images/Roboto-Regular.ttf'))
            .buffer
            .asByteData());
    final boldFont = pw.Font.ttf(
        (await rootBundle.load('assets/images/Roboto-Bold.ttf'))
            .buffer
            .asByteData());

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _sectionTitle("Donor Details", boldFont),
              _sectionContent([
                _receiptRow("Name", donation.donarName ?? "", regularFont, boldFont),
                _receiptRow("Email", donation.email ?? "", regularFont, boldFont),
                _receiptRow("Donation Date", dateAndTime(donation.donationDate ?? ""), regularFont, boldFont),
                _receiptRow("Address", donation.address ?? "", regularFont, boldFont),
                _receiptRow("Contact No", donation.contanctNumber ?? "", regularFont, boldFont),
              ]),
              pw.SizedBox(height: 30),
              _sectionTitle("Foundation Details", boldFont),
              _sectionContent([
                _receiptRow("Foundation Name", "Egm Foundation", regularFont, boldFont),
                _receiptRow("Email", "fundatiaegm@gmail.com", regularFont, boldFont),
                _receiptRow("Address", "Str. Govora, No. 11, Cluj-Napoca, Jud. CJ Work point: Str. Lotrului, No. 2, Oradea, Jud. BH Fiscal code: 15144136", regularFont, boldFont),
                _receiptRow("Contact", "(0771) 632 120", regularFont, boldFont),
              ]),
              pw.SizedBox(height: 30),
              _descriptionAndAmountHeader(boldFont),
              _descriptionAndAmountRow("Donation To the EGM Foundation", donation.donationAmountWithCurrancy ?? "", regularFont),
              pw.SizedBox(height: 20),
              _totalAmountRow("Total Amount: ${donation.donationAmountWithCurrancy ?? ""}", boldFont),
            ],
          );
        },
      ),
    );

    final directory = Platform.isAndroid
        ? await getExternalStorageDirectory() // Better path for Android
        : await getApplicationDocumentsDirectory();

    final filePath = "${directory?.path}/donation_${generateRandomString(20)}.pdf";
    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());

    return filePath;
  }

  /// Section Title Widget
  pw.Widget _sectionTitle(String title, pw.Font boldFont) {
    return pw.Text(
      title,
      style: pw.TextStyle(font: boldFont, fontSize: extraLargeFont),
    );
  }

  /// Section Content Wrapper
  pw.Widget _sectionContent(List<pw.Widget> children) {
    return pw.Column(children: children);
  }

  /// A single row for key-value pairs in the receipt
  pw.Widget _receiptRow(
      String title, String value, pw.Font regularFont, pw.Font boldFont) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          '$title: ',
          style: pw.TextStyle(font: boldFont, fontSize: largeMediumFont),
        ),
        pw.Expanded(
          child: pw.Text(value,
              maxLines: 6,
              style: pw.TextStyle(font: regularFont, fontSize: largeMediumFont)),
        ),
      ],
    );
  }

  /// Header for Description & Amount
  pw.Widget _descriptionAndAmountHeader(pw.Font boldFont) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text("Description",
            style: pw.TextStyle(font: boldFont, fontSize: largeMediumFont)),
        pw.Text("Amount", style: pw.TextStyle(font: boldFont, fontSize: largeMediumFont)),
      ],
    );
  }

  /// Row for description and amount
  pw.Widget _descriptionAndAmountRow(
      String description, String amount, pw.Font regularFont) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Expanded(
          child: pw.Text(description,
              style: pw.TextStyle(font: regularFont, fontSize: mediumFont)),
        ),
        pw.Text(amount, style: pw.TextStyle(font: regularFont, fontSize: mediumFont)),
      ],
    );
  }

  /// Total Amount Row
  pw.Widget _totalAmountRow(String totalAmount, pw.Font boldFont) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.end,
      children: [
        pw.Text(totalAmount, style: pw.TextStyle(font: boldFont, fontSize: largeFont)),
      ],
    );
  }
}
