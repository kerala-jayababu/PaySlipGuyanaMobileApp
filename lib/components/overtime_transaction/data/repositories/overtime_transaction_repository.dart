import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_allow_model.dart';
import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_transaction_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

class OvertimeTransactionRepository {

  Future<ApiResult<OvertimeTransactionModel>> fetchOvertimeTransactionData(
      String startDate,
      ) async {
    String userID = await SharedPrefManager.shared.getUserID();
    return await apiHelper.get<OvertimeTransactionModel>(
      "${AppConstants.overtimeTransactionUrl}EmployeeId=$userID&date=$startDate",
      parse: (body) => OvertimeTransactionModel.fromJson(body),
    );
  }

  Future<ApiResult<OvertimeAllowedResponse>> checkOvertimeAllowed() async {
    String userID = await SharedPrefManager.shared.getUserID();
    return await apiHelper.get<OvertimeAllowedResponse>(
      "${AppConstants.overTimeTransactionAllowedUrl}$userID",
      parse: (body) => OvertimeAllowedResponse.fromJson(body),
    );
  }

}
