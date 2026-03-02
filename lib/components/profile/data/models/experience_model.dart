class ExperienceModel {
  bool? success;
  String? message;
  List<ExperienceData>? data;

  ExperienceModel({this.success, this.message, this.data});

  ExperienceModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ExperienceData>[];
      json['data'].forEach((v) {
        data!.add(new ExperienceData.fromJson(v));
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

class ExperienceData {
  int? idEmployeeExperience;
  int? idEmployee;
  String? employeeName;
  String? employeeCode;
  String? companyName;
  dynamic companyAddress;
  int? idCountry;
  String? designation;
  String? reasonForLeaving;
  dynamic lastDrawnSalary;
  dynamic experienceInYears;
  String? department;
  String? employmentType;
  String? fromDate;
  String? toDate;
  dynamic experienceCertificatePath;
  dynamic certificateFileName;
  dynamic certificateBinary;

  ExperienceData(
      {this.idEmployeeExperience,
        this.idEmployee,
        this.employeeName,
        this.employeeCode,
        this.companyName,
        this.companyAddress,
        this.idCountry,
        this.designation,
        this.reasonForLeaving,
        this.lastDrawnSalary,
        this.experienceInYears,
        this.department,
        this.employmentType,
        this.fromDate,
        this.toDate,
        this.experienceCertificatePath,
        this.certificateFileName,
        this.certificateBinary});

  ExperienceData.fromJson(Map<String, dynamic> json) {
    idEmployeeExperience = json['idEmployeeExperience'];
    idEmployee = json['idEmployee'];
    employeeName = json['employeeName'];
    employeeCode = json['employeeCode'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    idCountry = json['idCountry'];
    designation = json['designation'];
    reasonForLeaving = json['reasonForLeaving'];
    lastDrawnSalary = json['lastDrawnSalary'];
    experienceInYears = json['experienceInYears'];
    department = json['department'];
    employmentType = json['employmentType'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    experienceCertificatePath = json['experienceCertificatePath'];
    certificateFileName = json['certificateFileName'];
    certificateBinary = json['certificateBinary'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeExperience'] = this.idEmployeeExperience;
    data['idEmployee'] = this.idEmployee;
    data['employeeName'] = this.employeeName;
    data['employeeCode'] = this.employeeCode;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['idCountry'] = this.idCountry;
    data['designation'] = this.designation;
    data['reasonForLeaving'] = this.reasonForLeaving;
    data['lastDrawnSalary'] = this.lastDrawnSalary;
    data['experienceInYears'] = this.experienceInYears;
    data['department'] = this.department;
    data['employmentType'] = this.employmentType;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['experienceCertificatePath'] = this.experienceCertificatePath;
    data['certificateFileName'] = this.certificateFileName;
    data['certificateBinary'] = this.certificateBinary;
    return data;
  }
}