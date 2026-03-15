import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/edit_leave_passage/ui/view.dart';
import 'package:payslipguyana/components/leave_passage/data/models/leave_passage_model.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class EditLeavePassageScreenView extends StatelessWidget {
  EditLeavePassageScreenView({required this.leavePassageID,required this.leavePassageData,required this.idSalaryMonth,Key? key}) : super(key: key);
String leavePassageID;
String idSalaryMonth;
  LeavePassageData leavePassageData;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().bgWhiteColor,
      extendBodyBehindAppBar: true,
      appBar: CommonAppBar.gradient(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.editLeavePassage,
              style: AppTextStyles().textStyle14WhiteBold,
            ),
            /*Text(
              AppStrings.editMissingDetail,
              style: AppTextStyles().textStyle10White,
            ),*/
          ],
        ),
        actions: [],
        centerTitle: false,
        showBack: false,
        leading: IconButton(
          onPressed: () => context.go("/$routeDashboard/$routeLeavePassage"),
          icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
        ),
      ),
      body: EditLeavePassageScreen(leavePassageID: leavePassageID,idSalaryMonth: idSalaryMonth,leavePassageData: leavePassageData),
    );
  }
}
