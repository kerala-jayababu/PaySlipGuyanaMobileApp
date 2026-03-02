class PaySlipDetailModel {
  bool? success;
  String? message;
  List<PaySlipDetailData>? data;

  PaySlipDetailModel({this.success, this.message, this.data});

  PaySlipDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PaySlipDetailData>[];
      json['data'].forEach((v) {
        data!.add(new PaySlipDetailData.fromJson(v));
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

class PaySlipDetailData {
  int? idEmployeeSalary;
  dynamic totalEarnings;
  dynamic totalDeductions;
  int? idEmployee;
  //Null? approvedDate;
  List<EmployeeSalaryDetails>? employeeSalaryDetails;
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
  //Null? phoneNumber2;
  String? currentStatus;
  String? overTimeAllowedStatus;

  PaySlipDetailData(
      {this.idEmployeeSalary,
        this.totalEarnings,
        this.totalDeductions,
        this.idEmployee,
        //this.approvedDate,
        this.employeeSalaryDetails,
        this.employeeCode,
        this.employeeName,
        this.idDesignation,
        this.designationName,
        this.idDepartment,
        this.departmentName,
        this.joiningDate,
        this.gender,
        this.emailID,
        this.phoneNumber1,
        //this.phoneNumber2,
        this.currentStatus,
        this.overTimeAllowedStatus});

  PaySlipDetailData.fromJson(Map<String, dynamic> json) {
    idEmployeeSalary = json['idEmployeeSalary'];
    totalEarnings = json['totalEarnings'];
    totalDeductions = json['totalDeductions'];
    idEmployee = json['idEmployee'];
    //approvedDate = json['approvedDate'];
    if (json['employeeSalaryDetails'] != null) {
      employeeSalaryDetails = <EmployeeSalaryDetails>[];
      json['employeeSalaryDetails'].forEach((v) {
        employeeSalaryDetails!.add(new EmployeeSalaryDetails.fromJson(v));
      });
    }
    employeeCode = json['employeeCode']??"";
    employeeName = json['employeeName']??"";
    idDesignation = json['idDesignation'];
    designationName = json['designationName']??"";
    idDepartment = json['idDepartment'];
    departmentName = json['departmentName']??"";
    joiningDate = json['joiningDate']??"";
    gender = json['gender']??"";
    emailID = json['emailID']??"";
    phoneNumber1 = json['phoneNumber1']??"";
    //phoneNumber2 = json['phoneNumber2']??"";
    currentStatus = json['currentStatus']??"";
    overTimeAllowedStatus = json['overTimeAllowedStatus']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeSalary'] = this.idEmployeeSalary;
    data['totalEarnings'] = this.totalEarnings;
    data['totalDeductions'] = this.totalDeductions;
    data['idEmployee'] = this.idEmployee;
    //data['approvedDate'] = this.approvedDate;
    if (this.employeeSalaryDetails != null) {
      data['employeeSalaryDetails'] =
          this.employeeSalaryDetails!.map((v) => v.toJson()).toList();
    }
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
    //data['phoneNumber2'] = this.phoneNumber2;
    data['currentStatus'] = this.currentStatus;
    data['overTimeAllowedStatus'] = this.overTimeAllowedStatus;
    return data;
  }
}

class EmployeeSalaryDetails {
  int? idEmployeeSalaryDetail;
  String? salaryHeadName;
  String? headType;
  dynamic amountGYD;
  dynamic amountUSD;
  dynamic ytdAmount;

  EmployeeSalaryDetails(
      {this.idEmployeeSalaryDetail,
        this.salaryHeadName,
        this.headType,
        this.amountGYD,
        this.amountUSD,
        this.ytdAmount});

  EmployeeSalaryDetails.fromJson(Map<String, dynamic> json) {
    idEmployeeSalaryDetail = json['idEmployeeSalaryDetail']??"";
    salaryHeadName = json['salaryHeadName']??"";
    headType = json['headType']??"";
    amountGYD = json['amountGYD']??0.0;
    amountUSD = json['amountUSD']??0.0;
    ytdAmount = json['ytdAmount']??0.0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeSalaryDetail'] = this.idEmployeeSalaryDetail;
    data['salaryHeadName'] = this.salaryHeadName;
    data['headType'] = this.headType;
    data['amountGYD'] = this.amountGYD;
    data['amountUSD'] = this.amountUSD;
    data['ytdAmount'] = this.ytdAmount;
    return data;
  }
}