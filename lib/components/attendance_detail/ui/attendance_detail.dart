import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/attendance_detail/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class AttendanceDetail extends StatelessWidget {
  AttendanceDetail({required this.date,required this.filterDate,required this.firstInTime,required this.lastOutTime,
    required this.totalHours,required this.actualHours,
    required this.expectedInTime,required this.expectedOutTime,
    required this.statusDetail,Key? key}) : super(key: key);
  String date;
  String filterDate;
  String firstInTime;
  String lastOutTime;
  String totalHours;
  String actualHours;
  String statusDetail;
  String expectedInTime;
  String expectedOutTime;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.attendanceDetail,
              style: AppTextStyles().textStyle14WhiteBold,
            ),
            /*Text(
              AppStrings.addMissingDetail2,
              style: AppTextStyles().textStyle10White,
            ),*/
          ],
        ),
        actions: [],
        centerTitle: false,
        showBack: false,
        leading:IconButton(onPressed: ()=>context.go("/$routeDashboard/$routeAttendanceReport"),
            icon: Icon(Icons.arrow_back,size: 20.0,color: Colors.white,)
        ),
      ),
      body: AttendanceDetailScreen(date: date,firstInTime: firstInTime,lastOutTime: lastOutTime,
      filterDate: filterDate,
      expectedInTime: expectedInTime,expectedOutTime: expectedOutTime,
      totalHours: totalHours,statusDetail:statusDetail,actualHours: actualHours),
    );
  }
}

