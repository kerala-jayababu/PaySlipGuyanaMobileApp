class GetAllSalaryMonthsModel {
  int? idSalaryMonth;
  String? salaryMonthText;
  String? salaryMonthDate;
  String? salaryGenerationStatus;

  GetAllSalaryMonthsModel(
      {this.idSalaryMonth,
        this.salaryMonthText,
        this.salaryMonthDate,
        this.salaryGenerationStatus});

  GetAllSalaryMonthsModel.fromJson(Map<String, dynamic> json) {
    idSalaryMonth = json['idSalaryMonth'];
    salaryMonthText = json['salaryMonthText']??"";
    salaryMonthDate = json['salaryMonthDate']??"";
    salaryGenerationStatus = json['salaryGenerationStatus']??"";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idSalaryMonth'] = this.idSalaryMonth;
    data['salaryMonthText'] = this.salaryMonthText;
    data['salaryMonthDate'] = this.salaryMonthDate;
    data['salaryGenerationStatus'] = this.salaryGenerationStatus;
    return data;
  }
}