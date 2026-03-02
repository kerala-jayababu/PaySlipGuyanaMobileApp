class GetSalaryDetailsEmployeeModel {
  bool? success;
  String? message;
  List<SalaryDetailsEmployeeData>? data;

  GetSalaryDetailsEmployeeModel(
      {this.success, this.message, this.data});

  GetSalaryDetailsEmployeeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <SalaryDetailsEmployeeData>[];
      json['data'].forEach((v) {
        data!.add(new SalaryDetailsEmployeeData.fromJson(v));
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

class SalaryDetailsEmployeeData {
  String? employeeCode;
  String? employeeName;
  int? idDesignation;
  String? designationName;
  int? idDepartment;
  String? departmentName;
  String? joiningDate;
  String? gender;
  String? emailID;
  String? phoneNumber1;
  String? phoneNumber2;
  String? currentStatus;
  String? overTimeAllowedStatus;
  List<EmployeeSalaries>? employeeSalaries;

  SalaryDetailsEmployeeData(
      {this.employeeCode,
        this.employeeName,
        this.idDesignation,
        this.designationName,
        this.idDepartment,
        this.departmentName,
        this.joiningDate,
        this.gender,
        this.emailID,
        this.phoneNumber1,
        this.phoneNumber2,
        this.currentStatus,
        this.overTimeAllowedStatus,
        this.employeeSalaries});

  SalaryDetailsEmployeeData.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode']??"";
    employeeName = json['employeeName']??"";
    idDesignation = json['idDesignation']??0;
    designationName = json['designationName']??"";
    idDepartment = json['idDepartment']??0;
    departmentName = json['departmentName']??"";
    joiningDate = json['joiningDate']??"";
    gender = json['gender']??"";
    emailID = json['emailID']??"";
    phoneNumber1 = json['phoneNumber1']??"";
    phoneNumber2 = json['phoneNumber2']??"";
    currentStatus = json['currentStatus']??"";
    overTimeAllowedStatus = json['overTimeAllowedStatus']??"";
    if (json['employeeSalaries'] != null) {
      employeeSalaries = <EmployeeSalaries>[];
      json['employeeSalaries'].forEach((v) {
        employeeSalaries!.add(new EmployeeSalaries.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    data['employeeName'] = this.employeeName;
    data['idDesignation'] = this.idDesignation;
    data['designationName'] = this.designationName;
    data['idDepartment'] = this.idDepartment;
    data['departmentName'] = this.departmentName;
    data['joiningDate'] = this.joiningDate;
    data['gender'] = this.gender;
    data['emailID'] = this.emailID;
    data['phoneNumber1'] = this.phoneNumber1;
    data['phoneNumber2'] = this.phoneNumber2;
    data['currentStatus'] = this.currentStatus;
    data['overTimeAllowedStatus'] = this.overTimeAllowedStatus;
    if (this.employeeSalaries != null) {
      data['employeeSalaries'] =
          this.employeeSalaries!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeSalaries {
  int? idEmployeeSalary;
  String? salaryMonthName;
  int? idSalaryMonth;
  dynamic totalEarnings;
  dynamic totalDeductions;

  EmployeeSalaries(
      {this.idEmployeeSalary,
        this.salaryMonthName,
        this.totalEarnings,
        this.totalDeductions});

  EmployeeSalaries.fromJson(Map<String, dynamic> json) {
    idEmployeeSalary = json['idEmployeeSalary'];
    salaryMonthName = json['salaryMonthName']??"";
    idSalaryMonth = json['idSalaryMonth'];
    totalEarnings = json['totalEarnings'];
    totalDeductions = json['totalDeductions'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeSalary'] = this.idEmployeeSalary;
    data['salaryMonthName'] = this.salaryMonthName;
    data['idSalaryMonth'] = this.idSalaryMonth;
    data['totalEarnings'] = this.totalEarnings;
    data['totalDeductions'] = this.totalDeductions;
    return data;
  }
}