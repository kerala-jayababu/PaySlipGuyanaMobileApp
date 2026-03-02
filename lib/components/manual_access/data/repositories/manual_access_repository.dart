import 'package:payslipguyana/components/manual_access/data/models/manual_access_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class ManualAccessRepository {
  Future<ApiResult<ManualAccessModel>> fetchClockInOutData(
      String todayDate,
      String employeeID,
      ) async {
    return await apiHelper.get<ManualAccessModel>(
      "${AppConstants.checkInCheckOutUrl}dateFrom=$todayDate&dateTo=$todayDate&idEmployee=$employeeID",
      parse: (body) => ManualAccessModel.fromJson(body),
    );
  }

  Future<ApiResult<String>> forgotAccessCardMissingEntryAPI(
  {required String employeeID,
    required int clockInDetailID,
    required String entryType,
    required String entryTime,
    required String entryDate,
    required String reason}
      ) async {
    final body = {
      "idClockInDetail":clockInDetailID,
      "idEmployee": employeeID,
      "entryType": entryType,//"OUT" or "IN",
      "entryDate": entryDate,
      "entryTime": entryTime,//"2026-02-26T05:33:33.223Z",
      "reason": reason
    };
    return await apiHelper.post<String>(
      AppConstants.forgotAccessCardMissingEntryUrl,
      data: body,
      dataKeys: ["data"], // extract string
      parse: (body) => body.toString(),
    );
  }
}