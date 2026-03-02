class AllWorkYearModel {
  int? idWorkYear;
  String? workDateFrom;
  String? workDateTo;
  String? displayText;

  AllWorkYearModel(
      {this.idWorkYear, this.workDateFrom, this.workDateTo, this.displayText});

  AllWorkYearModel.fromJson(Map<String, dynamic> json) {
    idWorkYear = json['idWorkYear'];
    workDateFrom = json['workDateFrom'];
    workDateTo = json['workDateTo'];
    displayText = json['displayText'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idWorkYear'] = this.idWorkYear;
    data['workDateFrom'] = this.workDateFrom;
    data['workDateTo'] = this.workDateTo;
    data['displayText'] = this.displayText;
    return data;
  }
}