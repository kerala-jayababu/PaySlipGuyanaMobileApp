class OTPResponseModel {
  bool? success;
  String? message;
  Data? data;

  OTPResponseModel({this.success, this.message, this.data});

  OTPResponseModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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

class Data {
  int? idEmployee;
  String? otpStatus;
  String? authorizedModules;
  String? name;
  String? role;
  String? token;
  String? email;
  String? employeePhotoFilePath;
  String? attachmentBlob;

  Data(
      {this.idEmployee,
        this.otpStatus,
        this.authorizedModules,
        this.name,
        this.role,
        this.token,
        this.email,
        this.employeePhotoFilePath,
        this.attachmentBlob});

  Data.fromJson(Map<String, dynamic> json) {
    idEmployee = json['idEmployee'];
    otpStatus = json['otpStatus']??"";
    authorizedModules = json['authorizedModules']??"";
    name = json['name']??"";
    role = json['role']??"";
    token = json['token']??"";
    email = json['email']??"";
    employeePhotoFilePath = json['employeePhotoFilePath']??"";
    attachmentBlob = json['attachmentBlob']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployee'] = this.idEmployee;
    data['otpStatus'] = this.otpStatus;
    data['authorizedModules'] = this.authorizedModules;
    data['name'] = this.name;
    data['role'] = this.role;
    data['token'] = this.token;
    data['email'] = this.email;
    data['employeePhotoFilePath'] = this.employeePhotoFilePath;
    data['attachmentBlob'] = this.attachmentBlob;
    return data;
  }
}