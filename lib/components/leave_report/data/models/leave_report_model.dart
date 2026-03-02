class LeaveReportModel {
  int? idEmployee;
  int? idLeaveType;
  String? leaveTypeCode;
  String? leaveTypeName;
  int? totalAllocated;
  dynamic totalTaken;
  dynamic totalApproved;
  dynamic totalRejected;
  dynamic totalBalance;

  LeaveReportModel(
      {this.idEmployee,
        this.idLeaveType,
        this.leaveTypeCode,
        this.leaveTypeName,
        this.totalAllocated,
        this.totalTaken,
        this.totalApproved,
        this.totalRejected,
        this.totalBalance});

  LeaveReportModel.fromJson(Map<String, dynamic> json) {
    idEmployee = json['idEmployee']??0;
    idLeaveType = json['idLeaveType']??0;
    leaveTypeCode = json['leaveTypeCode']??"";
    leaveTypeName = json['leaveTypeName']??"";
    totalAllocated = json['totalAllocated']??0;
    totalTaken = json['totalTaken']??0.0;
    totalApproved = json['totalApproved']??0.0;
    totalRejected = json['totalRejected']??0.0;
    totalBalance = json['totalBalance']??0.0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployee'] = this.idEmployee;
    data['idLeaveType'] = this.idLeaveType;
    data['leaveTypeCode'] = this.leaveTypeCode;
    data['leaveTypeName'] = this.leaveTypeName;
    data['totalAllocated'] = this.totalAllocated;
    data['totalTaken'] = this.totalTaken;
    data['totalApproved'] = this.totalApproved;
    data['totalRejected'] = this.totalRejected;
    data['totalBalance'] = this.totalBalance;
    return data;
  }
}