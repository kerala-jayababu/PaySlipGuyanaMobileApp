import 'package:payslipguyana/components/login/data/models/login_response_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class LoginRepository {

  final ApiHelper apiHelper = ApiHelper();

  Future<ApiResult<OtpResponse>> getOTP(String email) async {

    return await apiHelper.get<OtpResponse>(
      "${AppConstants.getOTPUrl}emailID=$email",

      // 🔥 Parse full response
      parse: (body) => OtpResponse.fromJson(body),
    );
  }
}
