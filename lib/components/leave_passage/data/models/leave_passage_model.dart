class LeavePassageModel {
  bool? success;
  String? message;
  List<LeavePassageData>? data;

  LeavePassageModel({this.success, this.message, this.data});

  LeavePassageModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <LeavePassageData>[];
      json['data'].forEach((v) {
        data!.add(new LeavePassageData.fromJson(v));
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

class LeavePassageData {
  int? idLeavePassage;
  int? idEmployee;
  int? idFinancialYear;
  int? idSalaryMonth;
  String? remarks;
  String? approvalStatus;
  double? leavePassageAmount;
  String? employeeCode;
  String? employeeName;
  String? departmentName;
  String? designationName;
  int? idDepartment;
  int? idDesignation;
  String? salaryMonthText;
  String? financialYearFrom;
  String? financialYearTo;
  String? leavePassageAmountFromLeavePassageAmount;

  LeavePassageData(
      {this.idLeavePassage,
        this.idEmployee,
        this.idFinancialYear,
        this.idSalaryMonth,
        this.remarks,
        this.approvalStatus,
        this.leavePassageAmount,
        this.employeeCode,
        this.employeeName,
        this.departmentName,
        this.designationName,
        this.idDepartment,
        this.idDesignation,
        this.salaryMonthText,
        this.financialYearFrom,
        this.financialYearTo,
        this.leavePassageAmountFromLeavePassageAmount});

  LeavePassageData.fromJson(Map<String, dynamic> json) {
    idLeavePassage = json['idLeavePassage']??0;
    idEmployee = json['idEmployee']??0;
    idFinancialYear = json['idFinancialYear']??0;
    idSalaryMonth = json['idSalaryMonth']??0;
    remarks = json['remarks']??"";
    approvalStatus = json['approvalStatus']??"";
    leavePassageAmount = json['leavePassageAmount']??0.0;
    employeeCode = json['employeeCode']??"";
    employeeName = json['employeeName']??"";
    departmentName = json['departmentName']??"";
    designationName = json['designationName']??"";
    idDepartment = json['idDepartment']??0;
    idDesignation = json['idDesignation']??0;
    salaryMonthText = json['salaryMonthText']??"";
    financialYearFrom = json['financialYearFrom']??"";
    financialYearTo = json['financialYearTo']??"";
    leavePassageAmountFromLeavePassageAmount =
    json['leavePassageAmountFromLeavePassageAmount']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idLeavePassage'] = this.idLeavePassage;
    data['idEmployee'] = this.idEmployee;
    data['idFinancialYear'] = this.idFinancialYear;
    data['idSalaryMonth'] = this.idSalaryMonth;
    data['remarks'] = this.remarks;
    data['approvalStatus'] = this.approvalStatus;
    data['leavePassageAmount'] = this.leavePassageAmount;
    data['employeeCode'] = this.employeeCode;
    data['employeeName'] = this.employeeName;
    data['departmentName'] = this.departmentName;
    data['designationName'] = this.designationName;
    data['idDepartment'] = this.idDepartment;
    data['idDesignation'] = this.idDesignation;
    data['salaryMonthText'] = this.salaryMonthText;
    data['financialYearFrom'] = this.financialYearFrom;
    data['financialYearTo'] = this.financialYearTo;
    data['leavePassageAmountFromLeavePassageAmount'] =
        this.leavePassageAmountFromLeavePassageAmount;
    return data;
  }
}