import 'dart:io';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:dio/dio.dart';

class AddOvertimeRepository {

  Future<ApiResult<dynamic>> addOvertimeTransactionAPI({
    required String startDate,
    required String startTime,
    required String endDate,
    required String endTime,
    required double durationInHours,
    required String reasonForOvertime,
    required String employeeId,
    required File? file,
  }) async {
    final formData;
    if(file!=null){
      formData = FormData.fromMap({
        "StartDate": startDate, // 01-20-2020
        "StartTime": startTime, // 09:00
        "EndDate": endDate, // 01-20-2020
        "EndTime": endTime, // 10:30
        "DurationInHours": durationInHours, // 90
        "ReasonForOvertime": reasonForOvertime,
        "IdEmployee": employeeId,
        "AppType":"SELFPORTAL",
        "Attachment": file.path.split('/').last,
        "File": await MultipartFile.fromFile(file.path, filename: file.path.split('/').last,
        ),
      });
    }else{
      formData = FormData.fromMap({
        "StartDate": startDate, // 01-20-2020
        "StartTime": startTime, // 09:00
        "EndDate": endDate, // 01-20-2020
        "EndTime": endTime, // 10:30
        "AppType":"SELFPORTAL",
        "DurationInHours": durationInHours, // 90
        "ReasonForOvertime": reasonForOvertime,
        "IdEmployee": employeeId,
      });
    }

    /*print("Body=> ${{
      "StartDate": startDate, // 01-20-2020
      "StartTime": startTime, // 09:00
      "EndDate": endDate, // 01-20-2020
      "EndTime": endTime, // 10:30
      "AppType":"SELFPORTAL",
      "DurationInHours": durationInHours, // 90
      "ReasonForOvertime": reasonForOvertime,
      "IdEmployee": employeeId,
    }}");*/
    return await apiHelper.post(
      AppConstants.addOvertimeTransactionUrl,
      data: formData,
    );
  }
}




