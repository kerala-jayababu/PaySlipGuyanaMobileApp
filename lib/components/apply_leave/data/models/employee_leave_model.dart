class EmployeeLeaveModel {
  bool? success;
  String? message;
  EmployeeLeaveData? data;

  EmployeeLeaveModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null
        ? EmployeeLeaveData.fromJson(json['data'])
        : null;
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
        this.details});

  EmployeeLeaveData.fromJson(Map<String, dynamic> json) {
    idEmployeeLeaveConfig = json['idEmployeeLeaveConfig'];
    idEmployee = json['idEmployee'];
    employeeName = json['employeeName'];
    departmentName = json['departmentName'];
    designationName = json['designationName'];
    joingDate = json['joingDate'];
    idLeaveTemplate = json['idLeaveTemplate'];
    leaveTemplateName = json['leaveTemplateName'];
    idYear = json['idYear'];
    effectiveFrom = json['effectiveFrom'];
    effectiveTo = json['effectiveTo'];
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
  int? allocatedDaysInYear;
  int? carryForwardDays;
  int? totalAllocatedDays;
  int? usedLeaveDays;
  int? balanceLeaveDays;
  String? applicableGender;
  bool? isPaid;
  double? salaryDeductionPercent;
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
    idEmployeeLeaveConfigDetail = json['idEmployeeLeaveConfigDetail'];
    idEmployeeLeaveConfig = json['idEmployeeLeaveConfig'];
    idLeaveTemplateDetail = json['idLeaveTemplateDetail'];
    idLeaveType = json['idLeaveType'];
    leaveTypeName = json['leaveTypeName'];
    leaveCode = json['leaveCode'];
    allocatedDaysInYear = json['allocatedDaysInYear'];
    carryForwardDays = json['carryForwardDays'];
    totalAllocatedDays = json['totalAllocatedDays'];
    usedLeaveDays = json['usedLeaveDays'];
    balanceLeaveDays = json['balanceLeaveDays'];
    applicableGender = json['applicableGender'];
    isPaid = json['isPaid'];
    salaryDeductionPercent = json['salaryDeductionPercent'];
    allowHalfDay = json['allowHalfDay']??false;
    requiresApproval = json['requiresApproval'];
    requiredApprovalLevel = json['requiredApprovalLevel'];
    requiresDocument = json['requiresDocument'];
    documentRequiredAfterDays = json['documentRequiredAfterDays'];
    isCarryForwardAllowed = json['isCarryForwardAllowed'];
    maxCarryForwardDays = json['maxCarryForwardDays'];
    includeHolidaysBetween = json['includeHolidaysBetween'];
    maxLeavesPerYear = json['maxLeavesPerYear'];
    maxLeavesPerMonth = json['maxLeavesPerMonth'];
    allowBackdatedLeave = json['allowBackdatedLeave'];
    backdateLimitDays = json['backdateLimitDays'];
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