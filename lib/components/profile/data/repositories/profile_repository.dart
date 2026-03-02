import 'package:payslipguyana/components/profile/data/models/bank_account_model.dart';
import 'package:payslipguyana/components/profile/data/models/experience_model.dart';
import 'package:payslipguyana/components/profile/data/models/profile_model.dart';
import 'package:payslipguyana/components/profile/data/models/qualification_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class ProfileRepository {

  Future<ApiResult<ProfileModel>> fetchProfileData(
      String employeeID,
  ) async {
    return await apiHelper.get<ProfileModel>(
      "${AppConstants.getEmployeeProfileUrl}Id=$employeeID",
      parse: (body) => ProfileModel.fromJson(body),
    );
  }
  Future<ApiResult<EmployeeBankAccountModel>> fetchBankAccountData(
      String employeeID,
      ) async {
    return await apiHelper.get<EmployeeBankAccountModel>(
      "${AppConstants.getEmployeeBankAccountsUrl}Id=$employeeID",
      parse: (body) => EmployeeBankAccountModel.fromJson(body),
    );
  }
  Future<ApiResult<QualificationModel>> fetchQualificationData(
      String employeeID,
      ) async {
    return await apiHelper.get<QualificationModel>(
      "${AppConstants.getEmployeeQualificationsUrl}idEmployee=$employeeID",
      parse: (body) => QualificationModel.fromJson(body),
    );
  }
  Future<ApiResult<ExperienceModel>> fetchExperienceData(
      String employeeID,
      ) async {
    return await apiHelper.get<ExperienceModel>(
      "${AppConstants.getEmployeeExperiencesUrl}idEmployee=$employeeID",
      parse: (body) => ExperienceModel.fromJson(body),
    );
  }
}
