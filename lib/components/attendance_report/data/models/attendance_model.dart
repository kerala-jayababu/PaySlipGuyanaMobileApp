class AttendanceModel {
  bool? success;
  String? message;
  List<Data>? data;

  AttendanceModel({this.success, this.message, this.data});

  AttendanceModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  int? idEmployee;
  String? employeeName;
  String? employeeCode;
  int? idDesignation;
  String? designationName;
  int? idDepartment;
  String? departmentName;
  String? attendanceDate;
  String? regularDayType;
  //Null? idShiftSchedule;
  String? firstInDateTime;
  String? lastOutDateTime;
  String? expectedInDateTime;
  String? expectedOutDateTime;
  int? totalDurationInMinutes;
  double? totalDurationInHours;
  int? actualDurationInMinutes;
  double? actualDurationInHours;
  int? expectedDurationInMinutes;
  int? minuteDifference;
  int? allowedTolerenceInMinutes;
  double? deficitHours;
  String? totalDurationHoursText;
  String? actualHoursText;
  //Null? statusType;
  String? statusDetails;
  //Null? reasonForShortTime;
  //Null? timeSheetApprovalStatus;
  int? idDayAttendance;

  Data(
      {this.idEmployee,
        this.employeeName,
        this.employeeCode,
        this.idDesignation,
        this.designationName,
        this.idDepartment,
        this.departmentName,
        this.attendanceDate,
        this.regularDayType,
       // this.idShiftSchedule,
        this.firstInDateTime,
        this.lastOutDateTime,
        this.expectedInDateTime,
        this.expectedOutDateTime,
        this.totalDurationInMinutes,
        this.totalDurationInHours,
        this.actualDurationInMinutes,
        this.actualDurationInHours,
        this.expectedDurationInMinutes,
        this.minuteDifference,
        this.allowedTolerenceInMinutes,
        this.deficitHours,
        this.totalDurationHoursText,
        this.actualHoursText,
        //this.statusType,
        this.statusDetails,
        //this.reasonForShortTime,
       // this.timeSheetApprovalStatus,
        this.idDayAttendance});

  Data.fromJson(Map<String, dynamic> json) {
    idEmployee = json['idEmployee'];
    employeeName = json['employeeName']??"";
    employeeCode = json['employeeCode']??"";
    idDesignation = json['idDesignation']??"";
    designationName = json['designationName']??"";
    idDepartment = json['idDepartment']??0;
    departmentName = json['departmentName']??"";
    attendanceDate = json['attendanceDate']??"";
    regularDayType = json['regularDayType']??"";
    //idShiftSchedule = json['idShiftSchedule'];
    firstInDateTime = json['firstInDateTime']??"";
    lastOutDateTime = json['lastOutDateTime']??"";
    expectedInDateTime = json['expectedInDateTime']??"";
    expectedOutDateTime = json['expectedOutDateTime']??"";
    totalDurationInMinutes = json['totalDurationInMinutes']??0;
    totalDurationInHours = json['totalDurationInHours']??0.0;
    actualDurationInMinutes = json['actualDurationInMinutes']??0;
    actualDurationInHours = json['actualDurationInHours']??0.0;
    expectedDurationInMinutes = json['expectedDurationInMinutes']??0;
    minuteDifference = json['minuteDifference']??0;;
    allowedTolerenceInMinutes = json['allowedTolerenceInMinutes']??0;
    deficitHours = json['deficitHours']??0.0;
    totalDurationHoursText = json['totalDurationHoursText']??"";
    actualHoursText = json['actualHoursText']??"";
    //statusType = json['statusType'];
    statusDetails = json['statusDetails']??"";
    //reasonForShortTime = json['reasonForShortTime'];
    //timeSheetApprovalStatus = json['timeSheetApprovalStatus'];
    idDayAttendance = json['idDayAttendance']??0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployee'] = this.idEmployee;
    data['employeeName'] = this.employeeName;
    data['employeeCode'] = this.employeeCode;
    data['idDesignation'] = this.idDesignation;
    data['designationName'] = this.designationName;
    data['idDepartment'] = this.idDepartment;
    data['departmentName'] = this.departmentName;
    data['attendanceDate'] = this.attendanceDate;
    data['regularDayType'] = this.regularDayType;
    //data['idShiftSchedule'] = this.idShiftSchedule;
    data['firstInDateTime'] = this.firstInDateTime;
    data['lastOutDateTime'] = this.lastOutDateTime;
    data['expectedInDateTime'] = this.expectedInDateTime;
    data['expectedOutDateTime'] = this.expectedOutDateTime;
    data['totalDurationInMinutes'] = this.totalDurationInMinutes;
    data['totalDurationInHours'] = this.totalDurationInHours;
    data['actualDurationInMinutes'] = this.actualDurationInMinutes;
    data['actualDurationInHours'] = this.actualDurationInHours;
    data['expectedDurationInMinutes'] = this.expectedDurationInMinutes;
    data['minuteDifference'] = this.minuteDifference;
    data['allowedTolerenceInMinutes'] = this.allowedTolerenceInMinutes;
    data['deficitHours'] = this.deficitHours;
    data['totalDurationHoursText'] = this.totalDurationHoursText;
    data['actualHoursText'] = this.actualHoursText;
    //data['statusType'] = this.statusType;
    data['statusDetails'] = this.statusDetails;
    //data['reasonForShortTime'] = this.reasonForShortTime;
    //data['timeSheetApprovalStatus'] = this.timeSheetApprovalStatus;
    data['idDayAttendance'] = this.idDayAttendance;
    return data;
  }
}