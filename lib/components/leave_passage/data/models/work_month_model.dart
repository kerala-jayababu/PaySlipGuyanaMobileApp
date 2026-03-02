class CurrentWorkYearMonthsModel {
  bool? success;
  String? message;
  List<WorkYearMonthsData>? data;

  CurrentWorkYearMonthsModel(
      {this.success, this.message, this.data});

  CurrentWorkYearMonthsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <WorkYearMonthsData>[];
      json['data'].forEach((v) {
        data!.add(new WorkYearMonthsData.fromJson(v));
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

class WorkYearMonthsData {
  int? idOrder;
  int? idSalaryMonth;
  int? idWorkYEar;
  String? monthName;

  WorkYearMonthsData({this.idOrder, this.idSalaryMonth, this.idWorkYEar, this.monthName});

  WorkYearMonthsData.fromJson(Map<String, dynamic> json) {
    idOrder = json['idOrder'];
    idSalaryMonth = json['idSalaryMonth'];
    idWorkYEar = json['idWorkYEar'];
    monthName = json['monthName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idOrder'] = this.idOrder;
    data['idSalaryMonth'] = this.idSalaryMonth;
    data['idWorkYEar'] = this.idWorkYEar;
    data['monthName'] = this.monthName;
    return data;
  }
}