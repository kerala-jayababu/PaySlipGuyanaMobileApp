import 'package:payslipguyana/components/dashboard/data/models/response_model.dart';
import 'package:payslipguyana/components/notification/data/models/notification_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';

class NotificationRepository {

  Future<ApiResult<NotificationModel>> fetchNotifications(employeeID) async {
    return await apiHelper.get<NotificationModel>(
      "${AppConstants.getEmployeeNotificationUrl}IdEmployee=$employeeID",
      parse: (body) => NotificationModel.fromJson(body),
    );
  }


  Future<ApiResult<ResponseModel>> updateNotifications(int notificationID) async {
    return await apiHelper.post<ResponseModel>(
      "${AppConstants.updateEmployeeNotificationUrl}idMobileNotification=$notificationID",
      data: {},
      parse: (body) => ResponseModel.fromJson(body),
    );
  }
}