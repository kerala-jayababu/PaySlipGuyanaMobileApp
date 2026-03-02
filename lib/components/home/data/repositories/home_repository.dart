import 'package:payslipguyana/components/home/data/models/employee_permissions_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class HomeRepository {

  Future<ApiResult<EmployeePermissionsModel>> fetchEmployeePermissionData(userID) async {
    return await apiHelper.get<EmployeePermissionsModel>(
      "${AppConstants.getEmployeePermissionsURL}id=$userID",
      parse: (body) => EmployeePermissionsModel.fromJson(body),
    );
  }
}




