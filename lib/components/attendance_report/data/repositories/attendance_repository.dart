
import 'package:payslipguyana/components/attendance_report/data/models/attendance_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
class AttendanceRepository {

  Future<ApiResult<AttendanceModel>> fetchAttendanceData(
      String fromDate,
      String toDate,
      String employeeID,
      ) async {
    return await apiHelper.get<AttendanceModel>(
      "${AppConstants.attendanceReportUrl}dateFrom=$fromDate&dateTo=$toDate&idEmployee=$employeeID",
      parse: (body) => AttendanceModel.fromJson(body),
    );
  }
}