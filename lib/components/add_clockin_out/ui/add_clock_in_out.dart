import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/add_clockin_out/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class AddMissingScreenView extends StatelessWidget {
  AddMissingScreenView({required this.date,required this.idClock,required this.missingType,
    required this.inTime,required this.outTime,Key? key}) : super(key: key);
  String date;
  String idClock;
  String missingType;
  String inTime;
  String outTime;

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.addMissingDetails,
              style: AppTextStyles().textStyle14WhiteBold,
            ),
          /* Text(
              AppStrings.addMissingDetail2,
              style: AppTextStyles().textStyle10White,
            ),*/
          ],
        ),
        actions: [],
        centerTitle: false,
        showBack: false,
        leading: IconButton(
          onPressed: () => context.go("/$routeDashboard/$routeClockInOut"),
          icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
        ),
      ),
      body: AddMissingScreen(idClock:idClock,date: date,missingType: missingType,inTime:inTime,outTime: outTime),
    );
  }
}
