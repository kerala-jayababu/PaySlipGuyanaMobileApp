class OvertimeTransactionModel {
  bool? success;
  String? message;
  List<OvertimeTransactionData>? data;

  OvertimeTransactionModel({this.success, this.message, this.data});

  OvertimeTransactionModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <OvertimeTransactionData>[];
      json['data'].forEach((v) {
        data!.add(new OvertimeTransactionData.fromJson(v));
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

class OvertimeTransactionData {
  int? idOvertimeTransaction;
  int? idEmployee;
  int? idOvertimeType;
  String? startDate;
  String? startTime;
  String? endDate;
  String? endTime;
  double? durationInHours;
  String? durationText;
  String? reasonForOvertime;
  String? attachment;
  String? salaryMonthText;
  dynamic salaryAccountedAmount;
  String? attachmentDescription;
  String? file;
  String? approvalStatus;
  String? dayType;
  String? createdBy;
  String? createdOn;
  String? apptype;
  String? attachmentBlob;
  String? employeeCode;
  String? employeeName;
  String? department;
  String? designation;
  int? idDepartment;
  int? idDesignation;
  String? otAmount;
  //List<Null>? overtimeConfigs;

  OvertimeTransactionData(
      {this.idOvertimeTransaction,
        this.idEmployee,
        this.idOvertimeType,
        this.startDate,
        this.startTime,
        this.endDate,
        this.endTime,
        this.durationInHours,
        this.durationText,
        this.reasonForOvertime,
        this.attachment,
        this.salaryMonthText,
  this.salaryAccountedAmount,

        this.attachmentDescription,
        this.file,
        this.approvalStatus,
        this.dayType,
        this.createdBy,
        this.createdOn,
        this.apptype,
        this.attachmentBlob,
        this.employeeCode,
        this.employeeName,
        this.department,
        this.designation,
        this.idDepartment,
        this.idDesignation,
        this.otAmount,
        //this.overtimeConfigs
      });

  OvertimeTransactionData.fromJson(Map<String, dynamic> json) {
    idOvertimeTransaction = json['idOvertimeTransaction']??0;
    idEmployee = json['idEmployee']??0;
    idOvertimeType = json['idOvertimeType']??0;
    startDate = json['startDate']??"";
    startTime = json['startTime']??"";
    endDate = json['endDate']??"";
    endTime = json['endTime']??"";
    durationInHours = json['durationInHours']??0.0;
    durationText = json['durationText']??"";
    reasonForOvertime = json['reasonForOvertime']??"";
    attachment = json['attachment']??"";
    salaryMonthText = json['salaryMonthText']??"";
    salaryAccountedAmount = json['salaryAccountedAmount']??0;
    attachmentDescription = json['attachmentDescription']??"";
    file = json['file']??"";
    approvalStatus = json['approvalStatus']??"";
    dayType = json['dayType']??"";
    createdBy = json['createdBy']??"";
    createdOn = json['createdOn']??"";
    apptype = json['apptype']??"";
    attachmentBlob = json['attachmentBlob']??"";
    employeeCode = json['employeeCode']??"";
    employeeName = json['employeeName']??"";
    department = json['department']??"";
    designation = json['designation']??"";
    idDepartment = json['idDepartment']??0;
    idDesignation = json['idDesignation']??0;
    otAmount = json['otAmount']??"";
   /* if (json['overtimeConfigs'] != null) {
      overtimeConfigs = <Null>[];
      json['overtimeConfigs'].forEach((v) {
        overtimeConfigs!.add(new Null.fromJson(v));
      });
    }*/
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idOvertimeTransaction'] = this.idOvertimeTransaction;
    data['idEmployee'] = this.idEmployee;
    data['idOvertimeType'] = this.idOvertimeType;
    data['startDate'] = this.startDate;
    data['startTime'] = this.startTime;
    data['endDate'] = this.endDate;
    data['endTime'] = this.endTime;
    data['durationInHours'] = this.durationInHours;
    data['durationText'] = this.durationText;
    data['reasonForOvertime'] = this.reasonForOvertime;
    data['attachment'] = this.attachment;
    data['salaryMonthText'] = this.salaryMonthText;
    data['salaryAccountedAmount'] = this.salaryAccountedAmount;
    data['attachmentDescription'] = this.attachmentDescription;
    data['file'] = this.file;
    data['approvalStatus'] = this.approvalStatus;
    data['dayType'] = this.dayType;
    data['createdBy'] = this.createdBy;
    data['createdOn'] = this.createdOn;
    data['apptype'] = this.apptype;
    data['attachmentBlob'] = this.attachmentBlob;
    data['employeeCode'] = this.employeeCode;
    data['employeeName'] = this.employeeName;
    data['department'] = this.department;
    data['designation'] = this.designation;
    data['idDepartment'] = this.idDepartment;
    data['idDesignation'] = this.idDesignation;
    data['otAmount'] = this.otAmount;
   /* if (this.overtimeConfigs != null) {
      data['overtimeConfigs'] =
          this.overtimeConfigs!.map((v) => v.toJson()).toList();
    }*/
    return data;
  }
}