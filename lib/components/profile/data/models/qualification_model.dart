class QualificationModel {
  bool? success;
  String? message;
  List<QualificationData>? data;

  QualificationModel({this.success, this.message, this.data});

  QualificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <QualificationData>[];
      json['data'].forEach((v) {
        data!.add(new QualificationData.fromJson(v));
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

class QualificationData {
  int? idEmployeeQualification;
  int? idEmployee;
  String? employeeName;
  String? employeeCode;
  int? idQualificationType;
  String? qualificationTypeName;
  String? qualificationName;
  int? yearOfCompletion;
  String? gradeOrPercentage;
  String? specialization;
  String? institutionName;
  int? idCountry;
  dynamic certificateDocumentPath;
  dynamic certificateFileName;
  dynamic certificateBinary;
  dynamic certificateDocument;

  QualificationData(
      {this.idEmployeeQualification,
        this.idEmployee,
        this.employeeName,
        this.employeeCode,
        this.idQualificationType,
        this.qualificationTypeName,
        this.qualificationName,
        this.yearOfCompletion,
        this.gradeOrPercentage,
        this.specialization,
        this.institutionName,
        this.idCountry,
        this.certificateDocumentPath,
        this.certificateFileName,
        this.certificateBinary,
        this.certificateDocument});

  QualificationData.fromJson(Map<String, dynamic> json) {
    idEmployeeQualification = json['idEmployeeQualification']??0;
    idEmployee = json['idEmployee']??0;
    employeeName = json['employeeName']??"";
    employeeCode = json['employeeCode']??"";
    idQualificationType = json['idQualificationType']??0;
    qualificationTypeName = json['qualificationTypeName']??"";
    qualificationName = json['qualificationName']??"";
    yearOfCompletion = json['yearOfCompletion']??"";
    gradeOrPercentage = json['gradeOrPercentage']??"";
    specialization = json['specialization']??"";
    institutionName = json['institutionName']??"";
    idCountry = json['idCountry']??0;
    certificateDocumentPath = json['certificateDocumentPath']??"";
    certificateFileName = json['certificateFileName']??"";
    certificateBinary = json['certificateBinary']??"";
    certificateDocument = json['certificateDocument']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeQualification'] = this.idEmployeeQualification;
    data['idEmployee'] = this.idEmployee;
    data['employeeName'] = this.employeeName;
    data['employeeCode'] = this.employeeCode;
    data['idQualificationType'] = this.idQualificationType;
    data['qualificationTypeName'] = this.qualificationTypeName;
    data['qualificationName'] = this.qualificationName;
    data['yearOfCompletion'] = this.yearOfCompletion;
    data['gradeOrPercentage'] = this.gradeOrPercentage;
    data['specialization'] = this.specialization;
    data['institutionName'] = this.institutionName;
    data['idCountry'] = this.idCountry;
    data['certificateDocumentPath'] = this.certificateDocumentPath;
    data['certificateFileName'] = this.certificateFileName;
    data['certificateBinary'] = this.certificateBinary;
    data['certificateDocument'] = this.certificateDocument;
    return data;
  }
}