class EmployeeBankAccountModel {
  bool? success;
  String? message;
  List<BankAccountData>? data;

  EmployeeBankAccountModel(
      {this.success, this.message, this.data});

  EmployeeBankAccountModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <BankAccountData>[];
      json['data'].forEach((v) {
        data!.add(new BankAccountData.fromJson(v));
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

class BankAccountData {
  int? idEmployeeBankAccount;
  int? idEmployee;
  int? idBank;
  String? accountNumber;
  int? idBankBranch;
  String? branchCode;
  dynamic salaryPercentageDistributed;
  String? currencyCode;
  String? abaRoutingNumber;
  String? disbursementType;
  String? bankName;
  String? branchName;

  BankAccountData(
      {this.idEmployeeBankAccount,
        this.idEmployee,
        this.idBank,
        this.accountNumber,
        this.idBankBranch,
        this.branchCode,
        this.salaryPercentageDistributed,
        this.currencyCode,
        this.abaRoutingNumber,
        this.disbursementType,
        this.bankName,
        this.branchName});

  BankAccountData.fromJson(Map<String, dynamic> json) {
    idEmployeeBankAccount = json['idEmployeeBankAccount'];
    idEmployee = json['idEmployee'];
    idBank = json['idBank'];
    accountNumber = json['accountNumber'];
    idBankBranch = json['idBankBranch'];
    branchCode = json['branchCode'];
    salaryPercentageDistributed = json['salaryPercentageDistributed'];
    currencyCode = json['currencyCode'];
    abaRoutingNumber = json['abaRoutingNumber'];
    disbursementType = json['disbursementType'];
    bankName = json['bankName'];
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idEmployeeBankAccount'] = this.idEmployeeBankAccount;
    data['idEmployee'] = this.idEmployee;
    data['idBank'] = this.idBank;
    data['accountNumber'] = this.accountNumber;
    data['idBankBranch'] = this.idBankBranch;
    data['branchCode'] = this.branchCode;
    data['salaryPercentageDistributed'] = this.salaryPercentageDistributed;
    data['currencyCode'] = this.currencyCode;
    data['abaRoutingNumber'] = this.abaRoutingNumber;
    data['disbursementType'] = this.disbursementType;
    data['bankName'] = this.bankName;
    data['branchName'] = this.branchName;
    return data;
  }
}