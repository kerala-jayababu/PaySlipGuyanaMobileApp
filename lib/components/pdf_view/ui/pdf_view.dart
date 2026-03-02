import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/pdf_view/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';

class PDFScreenView extends StatelessWidget {
  PDFScreenView({required this.filePath,required this.monthName, Key? key}) : super(key: key);
  String filePath;
  String monthName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().bgGrayColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Text(
            monthName,
              style: AppTextStyles().textStyle14WhiteBold,
            ),

        actions: [],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed: ()=>context.go("/$routeDashboard/$routePaySlip"),
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: PdfViewScreen(filePath: filePath,),
    );
  }
}

