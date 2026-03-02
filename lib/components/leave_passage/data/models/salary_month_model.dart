class SalaryMonthsModel {
  int? idSalaryMonth;
  String? salaryMonthText;
  String? salaryMonthDate;

  SalaryMonthsModel(
      {this.idSalaryMonth,
        this.salaryMonthText,
        this.salaryMonthDate});

  SalaryMonthsModel.fromJson(Map<String, dynamic> json) {
    idSalaryMonth = json['idSalaryMonth'];
    salaryMonthText = json['salaryMonthText'];
    salaryMonthDate = json['salaryMonthDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idSalaryMonth'] = this.idSalaryMonth;
    data['salaryMonthText'] = this.salaryMonthText;
    data['salaryMonthDate'] = this.salaryMonthDate;
    return data;
  }
}