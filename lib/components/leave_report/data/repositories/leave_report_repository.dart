import 'package:payslipguyana/components/apply_leave/data/models/year_model.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_report_model.dart';
import 'package:payslipguyana/components/otp/data/models/otp_response_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

class LeaveReportRepository {

  Future<ApiResult<List<AllWorkYearModel>>> fetchAllWorkYearsListData() async {
    return await apiHelper.get<List<AllWorkYearModel>>(
      AppConstants.getAllWorkYears,
      parse: (body) {
        final List list = body as List;
        return list
            .map((e) => AllWorkYearModel.fromJson(e))
            .toList();
      },
    );
  }

  Future<ApiResult<List<LeaveReportModel>>> fetchLeaveReportData(int workYearID) async {

    final userID = await SharedPrefManager.shared.getUserID();

    return await apiHelper.get<List<LeaveReportModel>>(
      "${AppConstants.leaveReportDashboardUrl}"
          "idEmployee=$userID"
          "&idYear=$workYearID",
      parse: (body) {if (body is List) {
          return body.map((e) => LeaveReportModel.fromJson(e)).toList();
        }
        return [];
      },
    );
  }
  Future<ApiResult<List<LeaveApplicationsEmployeeModel>>> fetchLeaveApplicationsEmployeeData() async {

    final userID = await SharedPrefManager.shared.getUserID();

    return await apiHelper.get<List<LeaveApplicationsEmployeeModel>>(
      "${AppConstants.leaveApplicationsEmployeeUrl}"
          "idEmployee=$userID"
          "&FromDate=2026-01-01"
          "&ToDate=2026-12-31",
      parse: (body) {
        if (body is List) {
          return body
              .map((e) => LeaveApplicationsEmployeeModel.fromJson(e))
              .toList();
        }
        return [];
      },
    );
  }
  Future<ApiResult<OTPResponseModel>> cancelLeaveApplication(
      String reason,
      String leaveApplicationID,
      ) async {

    final body = {
      "idLeaveApplication": leaveApplicationID,
      "cancelReason": reason
    };
    return await apiHelper.post<OTPResponseModel>(
      AppConstants.cancelLeaveApplicationsUrl,
      data: body,
      dataKeys: ["data"],
      parse: (body) => OTPResponseModel.fromJson(body),
    );
  }

}
