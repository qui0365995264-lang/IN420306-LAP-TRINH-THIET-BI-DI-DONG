
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/auth_result.dart';

class ApiService {
  // API lấy thông tin
  static const String catFactUrl =
      'https://catfact.ninja/fact';

  // API đăng ký tài khoản
  static const String registerUrl =
      'http://restapi.adequateshop.com/api/authaccount/registration';

  // API đăng nhập
  static const String loginUrl =
      'http://restapi.adequateshop.com/api/authaccount/login';

  // Header dùng chung cho các request JSON
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // Hàm lấy dữ liệu Cat Fact bằng phương thức GET
  Future<String> getCatFact() async {
    try {
      final response = await http
          .get(Uri.parse(catFactUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(
          utf8.decode(response.bodyBytes),
        );

        return data['fact'].toString();
      }

      throw Exception(
        'Không thể lấy Cat Fact. '
            'Mã lỗi: ${response.statusCode}',
      );
    } on TimeoutException {
      throw Exception('Kết nối Cat Fact quá thời gian chờ.');
    } on http.ClientException catch (e) {
      throw Exception('Lỗi kết nối Cat Fact: $e');
    } on FormatException {
      throw Exception('Dữ liệu Cat Fact không hợp lệ.');
    }
  }

  // Hàm đăng ký tài khoản bằng phương thức POST
  Future<AuthResult> register(
      String name,
      String email,
      String password,
      ) async {
    try {
      final response = await http
          .post(
        Uri.parse(registerUrl),
        headers: headers,
        body: jsonEncode({
          'name': name.trim(),
          'email': email.trim(),
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 15));

      return _handleAuthResponse(response);
    } on TimeoutException {
      throw Exception('Đăng ký thất bại: Máy chủ phản hồi quá lâu.');
    } on http.ClientException catch (e) {
      throw Exception('Không thể kết nối máy chủ: $e');
    }
  }

  // Hàm đăng nhập bằng phương thức POST
  Future<AuthResult> login(
      String email,
      String password,
      ) async {
    try {
      final response = await http
          .post(
        Uri.parse(loginUrl),
        headers: headers,
        body: jsonEncode({
          'email': email.trim(),
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 15));

      return _handleAuthResponse(response);
    } on TimeoutException {
      throw Exception('Đăng nhập thất bại: Máy chủ phản hồi quá lâu.');
    } on http.ClientException catch (e) {
      throw Exception('Không thể kết nối máy chủ: $e');
    }
  }

  // Xử lý kết quả trả về từ API đăng nhập và đăng ký
  AuthResult _handleAuthResponse(http.Response response) {
    final body = utf8.decode(response.bodyBytes);

    // Kiểm tra dữ liệu JSON
    dynamic decoded;

    try {
      decoded = jsonDecode(body);
    } on FormatException {
      throw Exception(
        'Máy chủ trả về dữ liệu không hợp lệ. '
            'Mã HTTP: ${response.statusCode}',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw Exception('Định dạng dữ liệu phản hồi không hợp lệ.');
    }

    final result = AuthResult.fromJson(decoded);

    // Kiểm tra mã trạng thái HTTP
    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return result;
    }

    throw Exception(
      result.message.isNotEmpty
          ? result.message
          : 'Yêu cầu thất bại. Mã HTTP: ${response.statusCode}',
    );
  }
}
