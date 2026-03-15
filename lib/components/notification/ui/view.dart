import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payslipguyana/components/notification/controller/notification_controller.dart';
import 'package:payslipguyana/components/notification/data/repositories/notification_repository.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/utils/caps_first_letter.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/html_text.dart';

class NotificationScreenView extends StatefulWidget {
  NotificationScreenView({Key? key}) : super(key: key);
  @override
  State<NotificationScreenView> createState() => _NotificationScreenViewState();
}

class _NotificationScreenViewState extends State<NotificationScreenView> {

  final NotificationController notificationController = Get.put(
    NotificationController(NotificationRepository()),
  );

  @override
  void dispose() {
    super.dispose();
  }
  @override
  void initState() {
    super.initState();
    notificationController.fetchNotifications(context);
  }

  @override
  Widget build(BuildContext buildContext) {
    final double topPadding = MediaQuery.of(buildContext).padding.top;
    return Padding(
      padding: EdgeInsets.only(top: topPadding, bottom: 15.0),
      child:
              Obx(() {
                if (notificationController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (notificationController.notifications.isEmpty) {
                  return Center(child: Text("No notifications",style: AppTextStyles().textStyle14Black));
                }

                return ListView.builder(
                  itemCount: notificationController.notifications.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final item = notificationController.notifications[index];

                    return Container(
                      decoration: boxDecorationBorder(
                          borderColor: Colors.black12,
                          color: Colors.white,radius: 15.0),
                      padding: EdgeInsets.all(10.0),
                      margin:EdgeInsets.only(left: 15.0,right: 15.0,bottom: 5.0,top: index==0?10.0:5.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.notifications,
                            color: item.readStatus! ? Colors.grey : Colors.blue,
                          ),
                          SizedBox(width: 10.0),
                          Expanded(child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                            Text(
                              capitalizeFirst(item.notificationType!),
                              style: item.readStatus! ?AppTextStyles().textStyle12Black54Bold:AppTextStyles().textStyle12BlackBold,
                            ),
                            SizedBox(height: 5.0),
                            Text(
                              item.notificationMessage!,
                              maxLines: 2,
                              style: item.readStatus! ?AppTextStyles().textStyle12Black54:AppTextStyles().textStyle12Black,
                            ),
                          ],)),
                          SizedBox(width: 10.0),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                formatDate(item.createdDate!),
                                style: item.readStatus! ?AppTextStyles().textStyle12Black54:AppTextStyles().textStyle12Black,
                              ),
                              SizedBox(height: 5.0),
                              GestureDetector(
                                onTap: (){
                                  notificationController.markAsRead(item);
                                  notificationController.updateNotifications(item.idMobileNotification!,context);
                                },
                                child: Container(
                                    decoration:
                                item.readStatus! ?
                                boxDecorationBorder(radius: 25.0,color: Colors.grey.shade50,borderColor: Colors.grey):
                                boxDecorationBorder(radius: 25.0,color: Colors.blue.shade50,borderColor: Colors.blue),
                                padding: EdgeInsets.only(left: 5.0,right: 5.0,top: 5.0,bottom: 5.0),
                                child:  Row(
                                  children: [
                                    Icon(
                                      Icons.notifications,
                                      color: item.readStatus! ? Colors.grey : Colors.blue,
                                      size: 15.0,
                                    ),
                                    SizedBox(width: 5.0),
                                    Text(
                                      "Mark Read",
                                      style: item.readStatus! ? AppTextStyles().textStyle10Black54 : AppTextStyles().textStyle10Black,

                                    )
                                  ],
                                )),
                              )
                            ],)
                        ],
                      ),
                    );

                     /* ListTile(
                      leading: Icon(
                        Icons.notifications,
                        color: item.isRead ? Colors.grey : Colors.blue,
                      ),
                      title: Text(
                        item.emailSubject,
                        style: TextStyle(
                          fontWeight: item.isRead
                              ? FontWeight.normal
                              : FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        item.notificationType,
                        style: AppTextStyles().textStyle13Black,
                      ),
                      trailing: Text(
                        formatDate(item.createdAt),
                        style: AppTextStyles().textStyle13Black,
                      ),
                      onTap: () {
FocusScope.of(context).requestFocus(FocusNode());
                        notificationController.markAsRead(item);
                        // Navigate using item.notificationLink if needed
                      },
                    );*/
                  },
                );
              }),
    );
  }
}
