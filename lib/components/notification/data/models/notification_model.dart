class NotificationModel {
  bool? success;
  String? message;
  List<NotificationData>? data;

  NotificationModel({this.success, this.message, this.data});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <NotificationData>[];
      json['data'].forEach((v) {
        data!.add(new NotificationData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NotificationData {
  int? idMobileNotification;
  String? viewType;
  int? idEmployee;
  String? notificationType;
  int? entityTablePrimaryKeyID;
  String? notificationMessage;
  String? createdDate;
  bool? readStatus;
  String? readDate;

  NotificationData(
      {this.idMobileNotification,
        this.viewType,
        this.idEmployee,
        this.notificationType,
        this.entityTablePrimaryKeyID,
        this.notificationMessage,
        this.createdDate,
        this.readStatus,
        this.readDate});

  NotificationData.fromJson(Map<String, dynamic> json) {
    idMobileNotification = json['idMobileNotification']??0;
    viewType = json['viewType']??"";
    idEmployee = json['idEmployee']??0;
    notificationType = json['notificationType']??"";
    entityTablePrimaryKeyID = json['entityTablePrimaryKeyID']??0;
    notificationMessage = json['notificationMessage']??"";
    createdDate = json['createdDate']??"";
    readStatus = json['readStatus']??"";
    readDate = json['readDate']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idMobileNotification'] = this.idMobileNotification;
    data['viewType'] = this.viewType;
    data['idEmployee'] = this.idEmployee;
    data['notificationType'] = this.notificationType;
    data['entityTablePrimaryKeyID'] = this.entityTablePrimaryKeyID;
    data['notificationMessage'] = this.notificationMessage;
    data['createdDate'] = this.createdDate;
    data['readStatus'] = this.readStatus;
    data['readDate'] = this.readDate;
    return data;
  }
}