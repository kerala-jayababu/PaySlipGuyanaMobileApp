import 'dart:io';
import 'package:payslipguyana/components/apply_leave/data/models/employee_leave_model.dart';
import 'package:payslipguyana/components/apply_leave/data/models/year_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:dio/dio.dart';

class LeaveRepository {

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

  Future<ApiResult<EmployeeLeaveModel>> fetchEmployeeLeaveListData(
      String employeeID,
      String idYear,
      ) async {
    return await apiHelper.get<EmployeeLeaveModel>(
      "${AppConstants.getLeaveEmployeeUrl}idEmployee=$employeeID&idYear=$idYear",
      parse: (body) => EmployeeLeaveModel.fromJson(body),
    );
  }

  Future<ApiResult<String>> calculateLeaveDays({
    required String fromDate,
    required String toDate,
    required bool isHalfDay,
    required bool IncludeHoliday,
  }) async {
    final url =
        "LeaveManagement/CalculateLeaveDaysAsync"
        "?fromDate=$fromDate"
        "&toDate=$toDate"
        "&IncludeHoliday=$IncludeHoliday"
        "&isHalfDay=false";

    return await apiHelper.get<String>(
      url,
      parse: (body) => body.toString(),//body is double ? body : double.tryParse(body.toString()) ?? 0.0,
    );
  }


  Future<ApiResult<dynamic>> addUpdateLeaveAPI({
    required String halfDayType,
    required String reason,
    required String fromDate,
    required String toDate,
    required double totalNoOfDays,
    required int idLeaveApplication,
    required int employeeId,
    required int idLeaveType,
    required String leaveTypeName,
    required bool isHalfDay,
    required File? file,
  }) async {
    final formData = FormData.fromMap({
      "HalfDayType": halfDayType, // 01-20-2020
      "Reason": reason, // 09:00
      "FromDate": fromDate, // 01-20-2020
      "ToDate": toDate, // 10:30
      "IdEmployee": employeeId, // 90
      "TotalNoOfDays": totalNoOfDays,
      "IdLeaveApplication": idLeaveApplication,
      "IdLeaveType": idLeaveType,
      "LeaveTypeName": leaveTypeName,
      "IsHalfDay": isHalfDay,
      "Documents": file!=null? await MultipartFile.fromFile(
        file.path,
        filename: file.path
            .split('/')
            .last,
      ):"",
    });
    return await apiHelper.post(
      AppConstants.applyLeaveUrl,
      data: formData,
    );
  }
}




