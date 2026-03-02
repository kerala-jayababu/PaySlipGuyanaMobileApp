class ClockInOutModel {
  bool? success;
  String? message;
  List<ClockInOutData>? data;

  ClockInOutModel({this.success, this.message, this.data});

  ClockInOutModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ClockInOutData>[];
      json['data'].forEach((v) {
        data!.add(new ClockInOutData.fromJson(v));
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

class ClockInOutData {
  int? orderNumber;
  String? clockDate;
  List<ClockDetails>? clockDetails;

  ClockInOutData({this.orderNumber, this.clockDate, this.clockDetails});

  ClockInOutData.fromJson(Map<String, dynamic> json) {
    orderNumber = json['orderNumber'];
    clockDate = json['clockDate']??"";
    if (json['clockDetails'] != null) {
      clockDetails = <ClockDetails>[];
      json['clockDetails'].forEach((v) {
        clockDetails!.add(new ClockDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['orderNumber'] = this.orderNumber;
    data['clockDate'] = this.clockDate;
    if (this.clockDetails != null) {
      data['clockDetails'] = this.clockDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ClockDetails {
  int? idClockDetails;
  String? inTime;
  String? outTime;
  double? totalINHours;
  int? totalInminutes;
  String? totalInHoursText;
  String? statusDetails;

  ClockDetails(
      {this.idClockDetails,
        this.inTime,
        this.outTime,
        this.totalINHours,
        this.totalInminutes,
        this.totalInHoursText,
        this.statusDetails});

  ClockDetails.fromJson(Map<String, dynamic> json) {
    idClockDetails = json['idClockDetails']??0;
    inTime = json['inTime']??"";
    outTime = json['outTime']??"";
    totalINHours = json['totalINHours']??0.0;
    totalInminutes = json['totalInminutes']??0;
    totalInHoursText = json['totalInHoursText']??"";
    statusDetails = json['statusDetails']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idClockDetails'] = this.idClockDetails;
    data['inTime'] = this.inTime;
    data['outTime'] = this.outTime;
    data['totalINHours'] = this.totalINHours;
    data['totalInminutes'] = this.totalInminutes;
    data['totalInHoursText'] = this.totalInHoursText;
    data['statusDetails'] = this.statusDetails;
    return data;
  }
}