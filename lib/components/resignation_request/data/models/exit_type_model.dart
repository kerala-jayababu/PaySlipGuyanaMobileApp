class ExitReasonModel {
  bool? success;
  String? message;
  List<ExitData>? data;

  ExitReasonModel({this.success, this.message, this.data});

  ExitReasonModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ExitData>[];
      json['data'].forEach((v) {
        data!.add(new ExitData.fromJson(v));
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

class ExitData {
  int? idExitReason;
  String? reasonCode;
  String? reasonName;
  bool? isActive;

  ExitData(
      {this.idExitReason,
        this.reasonCode,
        this.reasonName,
        this.isActive});

  ExitData.fromJson(Map<String, dynamic> json) {
    idExitReason = json['idExitReason'];
    reasonCode = json['reasonCode'];
    reasonName = json['reasonName'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idExitReason'] = this.idExitReason;
    data['reasonCode'] = this.reasonCode;
    data['reasonName'] = this.reasonName;
    data['isActive'] = this.isActive;
    return data;
  }
}