class ExitTypeModel {
  final int idExitType;
  final String typeCode;
  final String typeName;
  final bool isActive;

  ExitTypeModel({
    required this.idExitType,
    required this.typeCode,
    required this.typeName,
    required this.isActive,
  });

  factory ExitTypeModel.fromJson(Map<String, dynamic> json) {
    return ExitTypeModel(
      idExitType: json['idExitType'],
      typeCode: json['typeCode'],
      typeName: json['typeName'],
      isActive: json['isActive'],
    );
  }
}
