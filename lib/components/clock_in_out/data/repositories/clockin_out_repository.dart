import 'package:payslipguyana/components/clock_in_out/data/models/bank_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class ClockInOutRepository {

  Future<ApiResult<ClockInOutModel>> fetchClockInOutData(
      String fromDate,
      String toDate,
      String employeeID,
      ) async {
    return await apiHelper.get<ClockInOutModel>(
      "${AppConstants.checkInCheckOutUrl}dateFrom=$fromDate&dateTo=$toDate&idEmployee=$employeeID",
      parse: (body) => ClockInOutModel.fromJson(body),
    );
  }
}
