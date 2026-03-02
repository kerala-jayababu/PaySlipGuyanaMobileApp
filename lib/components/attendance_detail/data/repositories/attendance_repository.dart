import 'package:payslipguyana/components/attendance_detail/data/models/attendance_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

class AttendanceDetailRepository {

  Future<ApiResult<List<AttendanceDetailData>>> fetchAttendanceDetailData(
      String date) async {
    String userID = await SharedPrefManager.shared.getUserID();
    return await apiHelper.get<List<AttendanceDetailData>>(
      "${AppConstants.attendanceDetailUrl}"
          "idEmployee=$userID&dateFrom=$date&dateTo=$date"
          "&idDepartment=0&missingEntryOnly=false",
      dataKeys: ["data"], // extracts List
      parse: (body) =>
          (body as List)
              .map((e) => AttendanceDetailData.fromJson(e))
              .toList(),
    );
  }
}