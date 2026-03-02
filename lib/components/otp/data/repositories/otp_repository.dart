import 'package:payslipguyana/components/otp/data/models/otp_response_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class OTPRepository {

  Future<ApiResult> resentOTP(String email) async {
    //var body = {"email": email};
    return await apiHelper.get("${AppConstants.getOTPUrl}emailID=$email", parse: null);
  }

  Future<ApiResult<OTPResponseModel>> validOTP(
      String email,
      String otpVal,
      ) async {
    return await apiHelper.get<OTPResponseModel>(
      "${AppConstants.validOTPUrl}emailID=$email&otp=$otpVal",
      parse: (body) => OTPResponseModel.fromJson(body),
    );
  }
}
