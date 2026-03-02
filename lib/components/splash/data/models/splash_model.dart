class SplashModel {
  bool? success;
  String? message;
  List<SplashData>? data;

  SplashModel({this.success, this.message, this.data});

  SplashModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <SplashData>[];
      json['data'].forEach((v) {
        data!.add(new SplashData.fromJson(v));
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

class SplashData {
  int? idSystemParameter;
  String? parameterName;
  String? parameterDescription;
  String? parameterValue;
  String? parameterBinaryValue;
  String? dataType;

  SplashData(
      {this.idSystemParameter,
        this.parameterName,
        this.parameterDescription,
        this.parameterValue,
        this.parameterBinaryValue,
        this.dataType});

  SplashData.fromJson(Map<String, dynamic> json) {
    idSystemParameter = json['idSystemParameter'];
    parameterName = json['parameterName'];
    parameterDescription = json['parameterDescription'];
    parameterValue = json['parameterValue'];
    parameterBinaryValue = json['parameterBinaryValue'];
    dataType = json['dataType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idSystemParameter'] = this.idSystemParameter;
    data['parameterName'] = this.parameterName;
    data['parameterDescription'] = this.parameterDescription;
    data['parameterValue'] = this.parameterValue;
    data['parameterBinaryValue'] = this.parameterBinaryValue;
    data['dataType'] = this.dataType;
    return data;
  }
}