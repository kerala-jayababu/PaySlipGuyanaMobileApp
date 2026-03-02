import 'dart:typed_data';

import 'package:payslipguyana/components/leave_passage/data/models/salary_month_model.dart';
import 'package:payslipguyana/components/pay_slip/data/models/payslip_detail_model.dart';
import 'package:payslipguyana/components/pay_slip/data/models/salary_details_employee_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class PayslipRepository {
  Future<ApiResult<List<SalaryMonthsModel>>> fetchSalaryMonthData(
    String employeeID,
  ) async {
    return await apiHelper.get<List<SalaryMonthsModel>>(
      "${AppConstants.getAllSalaryMonthsUrl}idEmployee=$employeeID",
      parse: (body) => List<SalaryMonthsModel>.from(
        body.map((e) => SalaryMonthsModel.fromJson(e)),
      ),
    );
  }

  Future<ApiResult<GetSalaryDetailsEmployeeModel>>
  fetchSalaryDetailsEmployeeData(
    int IdSalaryMonthFrom,
    int IdSalaryMonthTo,
    String employeeID,
  ) async {
    return await apiHelper.get<GetSalaryDetailsEmployeeModel>(
      "${AppConstants.getSalaryDetailsEmployeeUrl}IdEmployee=$employeeID&IdSalaryMonthFrom=$IdSalaryMonthFrom&IdSalaryMonthTo=$IdSalaryMonthTo",
      parse: (body) => GetSalaryDetailsEmployeeModel.fromJson(body),
    );
  }

  Future<ApiResult<Uint8List>> generatePayslipPdf(
      String idEmployeeSalary,
      ) async {
    return await apiHelper.postBytes(
      AppConstants.generatePayslipPdfUrl,
      queryParameters: {
        "idEmployeeSalary": idEmployeeSalary,
      },
    );
  }

  Future<ApiResult<PaySlipDetailModel>> fetchPaySlipDetails(
    String IdSalaryMonth,
      String employeeID,
  ) async {
    return await apiHelper.get<PaySlipDetailModel>(
      "${AppConstants.getPaySlipDetailsUrl}IdEmployee=$employeeID&IdSalaryMonth=$IdSalaryMonth",
      parse: (body) => PaySlipDetailModel.fromJson(body),
    );
  }
}
