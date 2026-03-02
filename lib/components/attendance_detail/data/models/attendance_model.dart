class AttendanceDetailModel {
  bool? success;
  String? message;
  List<AttendanceDetailData>? data;

  AttendanceDetailModel(
      {this.success, this.message, this.data});

  AttendanceDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <AttendanceDetailData>[];
      json['data'].forEach((v) {
        data!.add(new AttendanceDetailData.fromJson(v));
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

class AttendanceDetailData {
  int? idEmployee;
  int? idClockDetails;
  String? employeeCode;
  String? emailID;
  String? employeeName;
  int? idDepartment;
  String? departmentCode;
  String? departmentName;
  int? idDesignation;
  String? designationName;
  String? clockDate;
  String? inTime;
  String? outTime;
  double? totalINHours;
  String? totalHoursText;
  String? clockType;
  String? statusDetails;

  AttendanceDetailData(
      {this.idEmployee,
        this.idClockDetails,
        this.employeeCode,
        this.emailID,
        this.employeeName,
        this.idDepartment,
        this.departmentCode,
        this.departmentName,
        this.idDesignation,
        this.designationName,
        this.clockDate,
        this.inTime,
        this.outTime,
        this.totalINHours,
        this.totalHoursText,
        this.clockType,
        this.statusDetails});

  AttendanceDetailData.fromJson(Map<String, dynamic> json) {
    idEmployee = json['idEmployee'];
    idClockDetails = json['idClockDetails'];
    employeeCode = json['employeeCode'];
    emailID = json['emailID'];
    employeeName = json['employeeName'];
    idDepartment = json['idDepartment'];
    departmentCode = json['departmentCode'];
    departmentName = json['departmentName'];
    idDesignation = json['idDesignation'];
    designationName = json['designationName'];
    clockDate = json['clockDate'];
    inTime = json['inTime']??"";
    outTime = json['outTime']??"";
    totalINHours = json['totalINHours'];
    totalHoursText = json['totalHoursText']??"";
    clockType = json['clockType'];
    statusDetails = json['statusDetails'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployee'] = this.idEmployee;
    data['idClockDetails'] = this.idClockDetails;
    data['employeeCode'] = this.employeeCode;
    data['emailID'] = this.emailID;
    data['employeeName'] = this.employeeName;
    data['idDepartment'] = this.idDepartment;
    data['departmentCode'] = this.departmentCode;
    data['departmentName'] = this.departmentName;
    data['idDesignation'] = this.idDesignation;
    data['designationName'] = this.designationName;
    data['clockDate'] = this.clockDate;
    data['inTime'] = this.inTime;
    data['outTime'] = this.outTime;
    data['totalINHours'] = this.totalINHours;
    data['totalHoursText'] = this.totalHoursText;
    data['clockType'] = this.clockType;
    data['statusDetails'] = this.statusDetails;
    return data;
  }
}