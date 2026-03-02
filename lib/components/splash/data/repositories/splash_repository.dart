
import 'package:payslipguyana/components/splash/data/models/splash_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class SplashRepository {

  Future<ApiResult<SplashModel>> fetchSplashData(
      ) async {
    return await apiHelper.get<SplashModel>(AppConstants.getSystemParametersUrl,
      parse: (body) => SplashModel.fromJson(body),
    );
  }
}