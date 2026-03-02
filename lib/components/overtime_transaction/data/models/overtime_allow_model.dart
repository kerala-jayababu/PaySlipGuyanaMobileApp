class OvertimeAllowedResponse {
  final int employeeId;
  final bool isOvertimeAllowed;

  OvertimeAllowedResponse({
    required this.employeeId,
    required this.isOvertimeAllowed,
  });

  factory OvertimeAllowedResponse.fromJson(Map<String, dynamic> json) {
    return OvertimeAllowedResponse(
      employeeId: json['employeeId'],
      isOvertimeAllowed: json['isOvertimeAllowed'],
    );
  }
}