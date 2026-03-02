class OtpResponse {
  final bool success;
  final String message;
  final int idEmployee;
  final String otp;

  OtpResponse({
    required this.success,
    required this.message,
    required this.idEmployee,
    required this.otp,
  });

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      idEmployee: json['data']?['idEmployee'] ?? 0,
      otp: json['data']?['otp'] ?? '',
    );
  }
}
