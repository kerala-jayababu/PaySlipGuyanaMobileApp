class LeaveApplicationsEmployeeModel {
  int? idLeaveApplication;
  int? idEmployee;
  String? employeeName;
  String? departmentName;
  String? designationName;
  int? idLeaveTemplateDetail;
  int? idLeaveType;
  String? leaveTypeName;
  String? reason;
  String? fromDate;
  String? toDate;
  dynamic totalLeaveDays;
  String? approvalStatus;
  String? halfDayType;
  String? applicationStatus;
  String? appliedOn;

  LeaveApplicationsEmployeeModel(
      {this.idLeaveApplication,
        this.idEmployee,
        this.employeeName,
        this.departmentName,
        this.designationName,
        this.idLeaveTemplateDetail,
        this.idLeaveType,
        this.leaveTypeName,
        this.reason,
        this.fromDate,
        this.toDate,
        this.totalLeaveDays,
        this.approvalStatus,
        this.halfDayType,
        this.applicationStatus,
        this.appliedOn});

  LeaveApplicationsEmployeeModel.fromJson(Map<String, dynamic> json) {
    idLeaveApplication = json['idLeaveApplication']??0;
    idEmployee = json['idEmployee']??0;
    employeeName = json['employeeName']??"";
    departmentName = json['departmentName']??"";
    designationName = json['designationName']??"";
    idLeaveTemplateDetail = json['idLeaveTemplateDetail']??0;
    idLeaveType = json['idLeaveType']??0;
    leaveTypeName = json['leaveTypeName']??0;
    reason = json['reason']??"";
    fromDate = json['fromDate']??"";
    toDate = json['toDate']??"";
    totalLeaveDays = json['totalLeaveDays']??"0";
    approvalStatus = json['approvalStatus']??"";
    applicationStatus = json['applicationStatus']??"";
    halfDayType = json['halfDayType']??"F";
    appliedOn = json['appliedOn']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idLeaveApplication'] = this.idLeaveApplication;
    data['idEmployee'] = this.idEmployee;
    data['employeeName'] = this.employeeName;
    data['departmentName'] = this.departmentName;
    data['designationName'] = this.designationName;
    data['idLeaveTemplateDetail'] = this.idLeaveTemplateDetail;
    data['idLeaveType'] = this.idLeaveType;
    data['leaveTypeName'] = this.leaveTypeName;
    data['reason'] = this.reason;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['totalLeaveDays'] = this.totalLeaveDays;
    data['approvalStatus'] = this.approvalStatus;
    data['applicationStatus'] = this.applicationStatus;
    data['halfDayType'] = this.halfDayType;
    data['appliedOn'] = this.appliedOn;
    return data;
  }
}