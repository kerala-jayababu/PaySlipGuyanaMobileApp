class ProfileModel {
  bool? success;
  String? message;
  List<ProfileData>? data;

  ProfileModel({this.success, this.message, this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ProfileData>[];
      json['data'].forEach((v) {
        data!.add(new ProfileData.fromJson(v));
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

class ProfileData {
  int? idEmployee;
  String? employeeCode;
  String? fullName;
  String? emailId;
  dynamic ssnNumber;
  String? phoneNumber1;
  dynamic phoneNumber2;
  dynamic whatsAppNumber;
  String? department;
  String? designation;
  String? reportingTo;
  dynamic budgetCode;
  dynamic taxIdNumber;
  String? address;
  String? currentStatus;
  String? dateOfBirth;
  String? joiningDate;
  String? gender;
  String? employeePhotoFilePath;
  String? attachmentBlob;
  String? employeeWorkType;
  String? overTimeAllowedStatus;

  ProfileData(
      {this.idEmployee,
        this.employeeCode,
        this.fullName,
        this.emailId,
        this.ssnNumber,
        this.phoneNumber1,
        this.phoneNumber2,
        this.whatsAppNumber,
        this.department,
        this.designation,
        this.reportingTo,
        this.budgetCode,
        this.taxIdNumber,
        this.address,
        this.currentStatus,
        this.dateOfBirth,
        this.joiningDate,
        this.gender,
        this.employeePhotoFilePath,
        this.attachmentBlob,
        this.employeeWorkType,
        this.overTimeAllowedStatus});

  ProfileData.fromJson(Map<String, dynamic> json) {
    idEmployee = json['idEmployee']??0;
    employeeCode = json['employeeCode']??"";
    fullName = json['fullName']??"";
    emailId = json['emailId']??"";
    ssnNumber = json['ssnNumber']??"";
    phoneNumber1 = json['phoneNumber1']??"";
    phoneNumber2 = json['phoneNumber2']??"";
    whatsAppNumber = json['whatsAppNumber']??"";
    department = json['department']??"";
    designation = json['designation']??"";
    reportingTo = json['reportingTo']??"";
    budgetCode = json['budgetCode']??"";
    taxIdNumber = json['taxIdNumber']??"";
    address = json['address']??"";
    currentStatus = json['currentStatus']??"";
    dateOfBirth = json['dateOfBirth']??"";
    joiningDate = json['joiningDate']??"";
    gender = json['gender']??"";
    employeePhotoFilePath = json['employeePhotoFilePath']??"";
    attachmentBlob = json['attachmentBlob']??"";
    employeeWorkType = json['employeeWorkType']??"";
    overTimeAllowedStatus = json['overTimeAllowedStatus']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployee'] = this.idEmployee;
    data['employeeCode'] = this.employeeCode;
    data['fullName'] = this.fullName;
    data['emailId'] = this.emailId;
    data['ssnNumber'] = this.ssnNumber;
    data['phoneNumber1'] = this.phoneNumber1;
    data['phoneNumber2'] = this.phoneNumber2;
    data['whatsAppNumber'] = this.whatsAppNumber;
    data['department'] = this.department;
    data['designation'] = this.designation;
    data['reportingTo'] = this.reportingTo;
    data['budgetCode'] = this.budgetCode;
    data['taxIdNumber'] = this.taxIdNumber;
    data['address'] = this.address;
    data['currentStatus'] = this.currentStatus;
    data['dateOfBirth'] = this.dateOfBirth;
    data['joiningDate'] = this.joiningDate;
    data['gender'] = this.gender;
    data['employeePhotoFilePath'] = this.employeePhotoFilePath;
    data['attachmentBlob'] = this.attachmentBlob;
    data['employeeWorkType'] = this.employeeWorkType;
    data['overTimeAllowedStatus'] = this.overTimeAllowedStatus;
    return data;
  }
}