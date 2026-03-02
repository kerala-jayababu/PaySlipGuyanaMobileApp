import 'dart:io';

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
class PdfViewScreen extends StatelessWidget {
  PdfViewScreen({required this.filePath, Key? key}) : super(key: key);
  String filePath;

  @override
  Widget build(BuildContext buildContext) {
    final double topPadding = MediaQuery
        .of(buildContext)
        .padding
        .top;
    return Padding(
        padding: EdgeInsets.only(top: topPadding, bottom: 15.0),
        child: SfPdfViewer.file(File(filePath)));
  }
}