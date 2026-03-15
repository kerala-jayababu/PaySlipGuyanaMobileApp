import 'package:payslipguyana/components/apply_leave/data/models/employee_leave_model.dart';
import 'package:payslipguyana/components/apply_leave/data/models/year_model.dart';
import 'package:payslipguyana/components/profile/data/models/profile_model.dart';
import 'package:payslipguyana/components/resignation_request/data/models/exit_type_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class ResignationRepository {

  Future<ApiResult<ProfileModel>> fetchProfileData(
      String employeeID,
      ) async {
    return await apiHelper.get<ProfileModel>(
      "${AppConstants.getEmployeeProfileUrl}Id=$employeeID",
      parse: (body) => ProfileModel.fromJson(body),
    );
  }

  Future<ApiResult<dynamic>> submitResignation({
    required String idExitCase,
    required String idEmployee,
    required String idExitReason,
    required String  employeeReason,
    required String proposedLWDDate
  }) async {
    final body ={
          "idExitCase": idExitCase,
          "idEmployee": idEmployee,
          "idExitReason": idExitReason,
          "employeeReasonDetails": employeeReason,
          "proposedLWD": proposedLWDDate
        };
    return await apiHelper.post(
      AppConstants.submitResignationUrl,
      data: body,
    );
  }
  Future<ApiResult<List<ExitData>>> fetchExitTypes() async {
    return await apiHelper.get<List<ExitData>>(
      AppConstants.getExitReasonsUrl,
      parse: (body) {
        final list = body['data'] as List? ?? [];
        return list.map((e) => ExitData.fromJson(e)).toList();
      },
    );
  }
}




