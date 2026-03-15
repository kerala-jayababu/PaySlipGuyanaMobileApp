import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/add_leave_passage/ui/view.dart';
import 'package:payslipguyana/components/widgets/common_appbar.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/config/strings.dart';
import 'package:payslipguyana/routes/routes.dart';

class AddLeavePassageScreenView extends StatelessWidget {
  AddLeavePassageScreenView({Key? key}) : super(key: key);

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
              AppStrings.addLeavePassage,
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
          onPressed: () => context.go("/$routeDashboard/$routeLeavePassage"),
          icon: Icon(Icons.arrow_back, size: 20.0, color: Colors.white),
        ),
      ),
      body: AddLeavePassageScreen(),
    );
  }
}
