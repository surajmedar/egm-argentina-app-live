import 'dart:io';
import 'package:egmfoundation/constants/font_weight.dart';
import 'package:egmfoundation/models/response/address_detail_response_model.dart';
import 'package:egmfoundation/models/response/order_detail_list_response_model.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter_pdfview/flutter_pdfview.dart';
import '../../../constants/common_diolog.dart';
import '../../../utils/common_extension.dart';

class OrderReceiptView extends StatefulWidget {
  final OrderModel orderDetail;
  final AddressModel? billingAddressModel;
  final AddressModel? shippingAddressModel;

  const OrderReceiptView({
    super.key,
    required this.orderDetail,
    required this.billingAddressModel,
    required this.shippingAddressModel,
  });

  @override
  State<OrderReceiptView> createState() => _OrderReceiptViewState();
}

class _OrderReceiptViewState extends State<OrderReceiptView> {
  String path = "";

  @override
  void initState() {
    super.initState();
    _generatePdf();
  }

  Future<void> _generatePdf() async {
    final String? pdfPath = await _createPdf(
      context,
      widget.orderDetail,
      billingAddress: widget.billingAddressModel,
      shippingAddress: widget.billingAddressModel == null
          ? null
          : widget.shippingAddressModel,
    );

    if (pdfPath != null && mounted) {
      setState(() {
        path = pdfPath;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Receipt'),
      ),
      body: path.isEmpty
          ? const Center(
              child: SizedBox(
                height: 50,
                width: 50,
                child: CircularProgressIndicator(),
              ),
            )
          : PDFView(
              filePath: path,
            ),
    );
  }

  Future<String?> _createPdf(
    BuildContext context,
    OrderModel orderDetail, {
    AddressModel? billingAddress,
    AddressModel? shippingAddress,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            mainAxisAlignment: pw.MainAxisAlignment.start,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _sectionTitle("Order Details"),
              _sectionContent([
                _receiptRow("Name", orderDetail.customerName ?? ""),
                pw.SizedBox(height: 12),
                _receiptRow("Order Number", orderDetail.orderNumber ?? ""),
                pw.SizedBox(height: 12),
                _receiptRow(
                  "Payment Name",
                  billingAddress == null ? "Online" : "Cash On Delivery",
                ),
              ]),
              if (billingAddress != null) ...[
                pw.SizedBox(height: 50),
                _sectionTitle("Billing Address"),
                _addressSection(billingAddress),
              ],
              if (shippingAddress != null) ...[
                pw.SizedBox(height: 50),
                _sectionTitle("Shipping Address"),
                _addressSection(shippingAddress),
              ],
              if (orderDetail.productMappingList?.isNotEmpty ?? false) ...[
                pw.SizedBox(height: 50),
                _descriptionAndAmountHeader(),
                pw.SizedBox(height: 12),
                pw.Flexible(
                  child: pw.ListView.builder(
                    itemCount: orderDetail.productMappingList?.length ?? 0,
                    itemBuilder: (context, index) {
                      final product = orderDetail.productMappingList?[index];
                      return _descriptionAndAmountRow(
                        product?.productName ?? "",
                        "${product?.quantity ?? 1}",
                        "${product?.mrpPrice ?? 0}",
                        "${product?.discountPrice ?? 0}",
                        "${product?.totalPrice ?? 0}",
                      );
                    },
                  ),
                ),
              ],
              pw.SizedBox(height: 30),
              pw.SizedBox(
                height: 50,
                child: _totalAmountRow(
                    "Total Amount: ${orderDetail.totalOrderPrice ?? "0.0"}"),
              )
            ],
          );
        },
      ),
    );

    final String appDir = await _getAppDirectory();
    final file = File("$appDir/order_${generateRandomString(20)}.pdf");

    await file.writeAsBytes(await pdf.save());
    if (context.mounted) {
      CommonLoading.showSnackBar(
        context,
        "File Downloaded successfully",
        SnackBarTypes.success,
      );
    }
    return file.path;
  }

  Future<String> _getAppDirectory() async {
    if (Platform.isAndroid) {
      return "/storage/emulated/0/Download";
    } else {
      return (await getApplicationDocumentsDirectory()).path;
    }
  }

  pw.Widget _sectionTitle(String title) {
    return pw.Text(
      title,
      style: pw.TextStyle(fontSize: doubleExtraLargeFont, fontWeight: pw.FontWeight.bold),
    );
  }

  pw.Widget _sectionContent(List<pw.Widget> children) {
    return pw.Column(
      children: children,
    );
  }

  pw.Widget _receiptRow(String title, String value) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.start,
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          '$title: ',
          style: pw.TextStyle(fontSize: largeFont, fontWeight: pw.FontWeight.bold),
        ),
        pw.Text(
          value,
          maxLines: 6,
          style: const pw.TextStyle(fontSize: largeFont),
        ),
      ],
    );
  }

  pw.Widget _addressSection(AddressModel address) {
    return _sectionContent([
      _receiptRow("Address",
          "${address.pinCode ?? ""} ${address.cityName ?? ""} ${address.stateName ?? ""} ${address.countryName ?? ""}"),
      pw.SizedBox(height: 12),
      _receiptRow("Phone Number", address.contactNumber ?? ""),
      pw.SizedBox(height: 12),
      _receiptRow("Email Id", address.emailId ?? ""),
    ]);
  }

  pw.Widget _descriptionAndAmountHeader() {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.SizedBox(
            width: 150,
            child: pw.Text("Product Name", style: _headerTextStyle())),
        pw.Text("Qty",
            textAlign: pw.TextAlign.right, style: _headerTextStyle()),
        pw.Text("U Price",
            textAlign: pw.TextAlign.right, style: _headerTextStyle()),
        pw.Text("Discount",
            textAlign: pw.TextAlign.right, style: _headerTextStyle()),
        pw.Text("Total Price",
            textAlign: pw.TextAlign.right, style: _headerTextStyle()),
      ],
    );
  }

  pw.Widget _descriptionAndAmountRow(
      String name, String qty, String up, String rd, String tp) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.SizedBox(
          width: 125,
          child: pw.Text(name,
              textAlign: pw.TextAlign.left,
              maxLines: 10,
              style: _normalTextStyle()),
        ),
        pw.SizedBox(
          width: 20,
          child: pw.Text(qty,
              textAlign: pw.TextAlign.center, style: _normalTextStyle()),
        ),
        pw.SizedBox(
          width: 50,
          child: pw.Text(up,
              textAlign: pw.TextAlign.center, style: _normalTextStyle()),
        ),
        pw.SizedBox(
          width: 50,
          child: pw.Text(rd,
              textAlign: pw.TextAlign.center, style: _normalTextStyle()),
        ),
        pw.SizedBox(
          width: 50,
          child: pw.Text(tp,
              textAlign: pw.TextAlign.center, style: _normalTextStyle()),
        ),
      ],
    );
  }

  pw.Widget _totalAmountRow(String totalAmount) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.end,
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        pw.Text(
          totalAmount,
          style: pw.TextStyle(fontSize: largeFont, fontWeight: pw.FontWeight.bold),
        ),
      ],
    );
  }

  pw.TextStyle _headerTextStyle() {
    return pw.TextStyle(fontSize: largeFont, fontWeight: pw.FontWeight.bold);
  }

  pw.TextStyle _normalTextStyle() {
    return const pw.TextStyle(fontSize: largeMediumFont);
  }
}
