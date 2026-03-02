import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/notification/data/models/notification_model.dart';
import 'package:payslipguyana/components/notification/data/repositories/notification_repository.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class NotificationController extends GetxController {
  final NotificationRepository notificationRepository;

  NotificationController(this.notificationRepository);

  RxBool isLoading = false.obs;
  RxBool isMarkLoading = false.obs;
  RxList<NotificationData> notifications = <NotificationData>[].obs;

  @override
  void onInit() {
    super.onInit();

  }

  Future<void> fetchNotifications(BuildContext context) async {
    try {
      isLoading(true);
      final userID = await SharedPrefManager.shared.getUserID();
      final result = await notificationRepository.fetchNotifications(userID);
      if (result.isSuccess && result.data != null) {
        notifications.assignAll(result.data!.data ?? []);
      } else {
        notifications.clear();
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
    } catch (e) {
      notifications.clear();
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isLoading(false);
    }
  }



  Future<void> updateNotifications(int notificationID,BuildContext context) async {
    try {
      isMarkLoading(true);
      await notificationRepository
          .updateNotifications(notificationID)
          .then((result) async {
        if (result.isSuccess && result.data != null) {

         /* showSnackBar(
            bgColor: Colors.green,
            message: result.msg,
            context: context,
          );*/
        } else {
          showSnackBar(
            bgColor: Colors.red,
            message: result.error,
            context: context,
          );
        }
      });
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isMarkLoading(false);
    }
  }

  void markAsRead(NotificationData notification) {
    final index = notifications.indexWhere((n) => n.idMobileNotification == notification.idMobileNotification);
    if (index != -1) {
      notifications[index] = NotificationData(
        idMobileNotification: notification.idMobileNotification,
        notificationType: notification.notificationType,
        notificationMessage: notification.notificationMessage,
        entityTablePrimaryKeyID: notification.entityTablePrimaryKeyID,
        readStatus: true,
        idEmployee: notification.idEmployee,
        createdDate: notification.createdDate,
        readDate: notification.readDate,
        viewType: notification.viewType,
      );
    }
  }
}
