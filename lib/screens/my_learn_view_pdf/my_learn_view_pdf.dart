import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class MyLearnViewPdf extends StatefulWidget {
  final String? viewPDf;
  const MyLearnViewPdf({super.key, this.viewPDf});

  @override
  State<MyLearnViewPdf> createState() => _MyLearnViewPdfState();
}

class _MyLearnViewPdfState extends State<MyLearnViewPdf> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 40.0),
        child: SfPdfViewer.network(
            widget.viewPDf ?? ""
        ),
      ),
    );
  }
}
