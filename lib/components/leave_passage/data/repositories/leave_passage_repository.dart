import 'package:payslipguyana/components/leave_passage/data/models/leave_passage_model.dart';
import 'package:payslipguyana/components/leave_passage/data/models/salary_month_model.dart';
import 'package:payslipguyana/components/leave_passage/data/models/work_month_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class LeavePassageRepository {

  Future<ApiResult<LeavePassageModel>> fetchLeavePassageData(String employeeID) async {
    return await apiHelper.get<LeavePassageModel>(
      "${AppConstants.getLeavePassagesListUrl}EmployeeId=$employeeID",
      parse: (body) => LeavePassageModel.fromJson(body),
    );
  }

  Future<ApiResult<List<SalaryMonthsModel>>> fetchSalaryMonthData(
      String employeeID) async {
    return await apiHelper.get<List<SalaryMonthsModel>>(
      "${AppConstants.getAllSalaryMonthsUrl}idEmployee=$employeeID",
      parse: (body) =>
      List<SalaryMonthsModel>.from(
        body.map((e) => SalaryMonthsModel.fromJson(e)),
      ),
    );
  }

  Future<ApiResult<CurrentWorkYearMonthsModel>> fetchCurrentWorkYearMonthsData() async {
    return await apiHelper.get<CurrentWorkYearMonthsModel>(
      AppConstants.getCurrentWorkYearMonthsUrl, parse: (body) => CurrentWorkYearMonthsModel.fromJson(body));
  }


  Future<ApiResult<String>> saveLeavePassageAPI(
      String employeeID,
      String remarks,
      String salaryMonthText,
      String idSalaryMonth,
      String idFinancialYear,
      ) async {
    final body = {
      "idEmployee": employeeID,
      "remarks": remarks,
      "idFinancialYear": idFinancialYear,
      "idSalaryMonth": idSalaryMonth,
      "salaryMonthText": salaryMonthText,
    };

    return await apiHelper.post<String>(
      AppConstants.addLeavePassagesListUrl,
      data: body,
      dataKeys: ["data"], // extract string
      parse: (body) => body.toString(),
    );
  }
  Future<ApiResult<String>> updateLeavePassageAPI({ required String employeeID,
    required String remarks,
    required String salaryMonthText,
    required String idSalaryMonth,
    required String idFinancialYear,
    required String leavePassageID,required LeavePassageData leavePassageData}
      ) async {
    /*print("Body ${ {
      "idEmployee": employeeID,
      "idLeavePassage": leavePassageID,
      "remarks": remarks,
      "idFinancialYear": idFinancialYear,
      "idSalaryMonth": idSalaryMonth,
      "salaryMonthText": salaryMonthText,
      "approvalStatus": leavePassageData.approvalStatus,
    }}");*/

    final body = {
      "idEmployee": employeeID,
      "idLeavePassage": leavePassageID,
      "remarks": remarks,
      "idFinancialYear": idFinancialYear,
      "idSalaryMonth": idSalaryMonth,
      "salaryMonthText": salaryMonthText,
      "approvalStatus": leavePassageData.approvalStatus,
      /*"leavePassageAmount": leavePassageData.leavePassageAmount,
      "employeeCode":leavePassageData.employeeCode,
      "employeeName":leavePassageData.employeeName,
      "departmentName": leavePassageData.departmentName,
      "designationName": leavePassageData.designationName,
      "idDepartment":leavePassageData.idDepartment,
      "idDesignation": leavePassageData.idDesignation,
      "financialYearFrom": leavePassageData.financialYearFrom,
      "financialYearTo": leavePassageData.financialYearTo,
      "leavePassageAmountFromLeavePassageAmount": leavePassageData.leavePassageAmountFromLeavePassageAmount,*/
    };

    return await apiHelper.post<String>(
      AppConstants.updateLeavePassagesListUrl,
      data: body,
      dataKeys: ["data"], // extract string
      parse: (body) => body.toString(),
    );
  }

}
