class EmployeeLeaveModel {
  bool? success;
  String? message;
  EmployeeLeaveData? data;

  EmployeeLeaveModel({this.success, this.message, this.data});

  EmployeeLeaveModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new EmployeeLeaveData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class EmployeeLeaveData {
  int? idEmployeeLeaveConfig;
  int? idEmployee;
  String? employeeName;
  String? departmentName;
  String? designationName;
  String? joingDate;
  int? idLeaveTemplate;
  String? leaveTemplateName;
  int? idYear;
  String? effectiveFrom;
  String? effectiveTo;
  String? approvalStatus;
  List<Details>? details;

  EmployeeLeaveData(
      {this.idEmployeeLeaveConfig,
        this.idEmployee,
        this.employeeName,
        this.departmentName,
        this.designationName,
        this.joingDate,
        this.idLeaveTemplate,
        this.leaveTemplateName,
        this.idYear,
        this.effectiveFrom,
        this.effectiveTo,
        this.approvalStatus,
        this.details});

  EmployeeLeaveData.fromJson(Map<String, dynamic> json) {
    idEmployeeLeaveConfig = json['idEmployeeLeaveConfig']??0;
    idEmployee = json['idEmployee']??0;
    employeeName = json['employeeName']??"";
    departmentName = json['departmentName']??"";
    designationName = json['designationName']??"";
    joingDate = json['joingDate']??"";
    idLeaveTemplate = json['idLeaveTemplate']??0;
    leaveTemplateName = json['leaveTemplateName']??"";
    idYear = json['idYear']??0;
    effectiveFrom = json['effectiveFrom']??"";
    effectiveTo = json['effectiveTo']??"";
    approvalStatus = json['approvalStatus']??"";
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(new Details.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeLeaveConfig'] = this.idEmployeeLeaveConfig;
    data['idEmployee'] = this.idEmployee;
    data['employeeName'] = this.employeeName;
    data['departmentName'] = this.departmentName;
    data['designationName'] = this.designationName;
    data['joingDate'] = this.joingDate;
    data['idLeaveTemplate'] = this.idLeaveTemplate;
    data['leaveTemplateName'] = this.leaveTemplateName;
    data['idYear'] = this.idYear;
    data['effectiveFrom'] = this.effectiveFrom;
    data['effectiveTo'] = this.effectiveTo;
    data['approvalStatus'] = this.approvalStatus;
    if (this.details != null) {
      data['details'] = this.details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  int? idEmployeeLeaveConfigDetail;
  int? idEmployeeLeaveConfig;
  int? idLeaveTemplateDetail;
  int? idLeaveType;
  String? leaveTypeName;
  String? leaveCode;
  double? allocatedDaysInYear;
  double? carryForwardDays;
  double? totalAllocatedDays;
  double? usedLeaveDays;
  double? balanceLeaveDays;
  String? applicableGender;
  bool? isPaid;
  double? salaryDeductionPercent;
  int? salaryDeductAfterDays;
  bool? allowHalfDay;
  bool? requiresApproval;
  int? requiredApprovalLevel;
  bool? requiresDocument;
  int? documentRequiredAfterDays;
  bool? isCarryForwardAllowed;
  int? maxCarryForwardDays;
  bool? includeHolidaysBetween;
  int? maxLeavesPerYear;
  int? maxLeavesPerMonth;
  bool? allowBackdatedLeave;
  int? backdateLimitDays;

  Details(
      {this.idEmployeeLeaveConfigDetail,
        this.idEmployeeLeaveConfig,
        this.idLeaveTemplateDetail,
        this.idLeaveType,
        this.leaveTypeName,
        this.leaveCode,
        this.allocatedDaysInYear,
        this.carryForwardDays,
        this.totalAllocatedDays,
        this.usedLeaveDays,
        this.balanceLeaveDays,
        this.applicableGender,
        this.isPaid,
        this.salaryDeductionPercent,
        this.salaryDeductAfterDays,
        this.allowHalfDay,
        this.requiresApproval,
        this.requiredApprovalLevel,
        this.requiresDocument,
        this.documentRequiredAfterDays,
        this.isCarryForwardAllowed,
        this.maxCarryForwardDays,
        this.includeHolidaysBetween,
        this.maxLeavesPerYear,
        this.maxLeavesPerMonth,
        this.allowBackdatedLeave,
        this.backdateLimitDays});

  Details.fromJson(Map<String, dynamic> json) {
    idEmployeeLeaveConfigDetail = json['idEmployeeLeaveConfigDetail']??0;
    idEmployeeLeaveConfig = json['idEmployeeLeaveConfig']??0;
    idLeaveTemplateDetail = json['idLeaveTemplateDetail']??0;
    idLeaveType = json['idLeaveType']??0;
    leaveTypeName = json['leaveTypeName']??"";
    leaveCode = json['leaveCode']??"";
    allocatedDaysInYear = json['allocatedDaysInYear']??0.0;
    carryForwardDays = json['carryForwardDays']??0.0;
    totalAllocatedDays = json['totalAllocatedDays']??0.0;
    usedLeaveDays = json['usedLeaveDays']??0.0;
    balanceLeaveDays = json['balanceLeaveDays']??0.0;
    applicableGender = json['applicableGender']??"";
    isPaid = json['isPaid']??false;
    salaryDeductionPercent = json['salaryDeductionPercent']??0.0;
    salaryDeductAfterDays = json['salaryDeductAfterDays']??0;
    allowHalfDay = json['allowHalfDay']??false;
    requiresApproval = json['requiresApproval']??false;
    requiredApprovalLevel = json['requiredApprovalLevel']??0;
    requiresDocument = json['requiresDocument']??false;
    documentRequiredAfterDays = json['documentRequiredAfterDays']??0;
    isCarryForwardAllowed = json['isCarryForwardAllowed']??false;
    maxCarryForwardDays = json['maxCarryForwardDays']??0;
    includeHolidaysBetween = json['includeHolidaysBetween']??false;
    maxLeavesPerYear = json['maxLeavesPerYear']??0;
    maxLeavesPerMonth = json['maxLeavesPerMonth']??0;
    allowBackdatedLeave = json['allowBackdatedLeave']??false;
    backdateLimitDays = json['backdateLimitDays']??0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeLeaveConfigDetail'] = this.idEmployeeLeaveConfigDetail;
    data['idEmployeeLeaveConfig'] = this.idEmployeeLeaveConfig;
    data['idLeaveTemplateDetail'] = this.idLeaveTemplateDetail;
    data['idLeaveType'] = this.idLeaveType;
    data['leaveTypeName'] = this.leaveTypeName;
    data['leaveCode'] = this.leaveCode;
    data['allocatedDaysInYear'] = this.allocatedDaysInYear;
    data['carryForwardDays'] = this.carryForwardDays;
    data['totalAllocatedDays'] = this.totalAllocatedDays;
    data['usedLeaveDays'] = this.usedLeaveDays;
    data['balanceLeaveDays'] = this.balanceLeaveDays;
    data['applicableGender'] = this.applicableGender;
    data['isPaid'] = this.isPaid;
    data['salaryDeductionPercent'] = this.salaryDeductionPercent;
    data['salaryDeductAfterDays'] = this.salaryDeductAfterDays;
    data['allowHalfDay'] = this.allowHalfDay;
    data['requiresApproval'] = this.requiresApproval;
    data['requiredApprovalLevel'] = this.requiredApprovalLevel;
    data['requiresDocument'] = this.requiresDocument;
    data['documentRequiredAfterDays'] = this.documentRequiredAfterDays;
    data['isCarryForwardAllowed'] = this.isCarryForwardAllowed;
    data['maxCarryForwardDays'] = this.maxCarryForwardDays;
    data['includeHolidaysBetween'] = this.includeHolidaysBetween;
    data['maxLeavesPerYear'] = this.maxLeavesPerYear;
    data['maxLeavesPerMonth'] = this.maxLeavesPerMonth;
    data['allowBackdatedLeave'] = this.allowBackdatedLeave;
    data['backdateLimitDays'] = this.backdateLimitDays;
    return data;
  }
}