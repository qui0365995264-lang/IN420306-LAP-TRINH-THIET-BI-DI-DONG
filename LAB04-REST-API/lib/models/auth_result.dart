
class AuthResult {
  final bool success;
  final String message;
  final String? token;
  final String? name;
  final String? email;

  AuthResult({
    required this.success,
    required this.message,
    this.token,
    this.name,
    this.email,
  });

  factory AuthResult.fromJson(Map<String, dynamic> json) {
    // Một số API trả dữ liệu bên trong thuộc tính data.
    final data = json['data'] is Map
        ? Map<String, dynamic>.from(json['data'])
        : json;

    return AuthResult(
      success: json['code'] == 0 ||
          json['success'] == true ||
          data['Token'] != null ||
          data['token'] != null,
      message: json['message']?.toString() ?? 'Không có thông báo',
      token: (data['Token'] ?? data['token'])?.toString(),
      name: (data['Name'] ?? data['name'])?.toString(),
      email: (data['Email'] ?? data['email'])?.toString(),
    );
  }
}
