
import 'package:flutter/material.dart';

class ContainerDimensionController extends ChangeNotifier {

  // Bán kính mặc định của hình tròn
  double _radius = 50.0;

  // Biến lưu thông báo lỗi
  String? _errorMessage;

  // Cho phép giao diện truy cập bán kính
  double get radius => _radius;

  // Cho phép giao diện truy cập thông báo lỗi
  String? get errorMessage => _errorMessage;

  // Cập nhật bán kính hình tròn
  void updateRadius(String value) {

    // Kiểm tra người dùng có nhập dữ liệu hay không
    if (value.trim().isEmpty) {
      _errorMessage = 'Vui lòng nhập bán kính!';
      notifyListeners();
      return;
    }

    // Chuyển dữ liệu từ chuỗi sang số
    double? newRadius = double.tryParse(value);

    // Kiểm tra dữ liệu có phải số hợp lệ không
    if (newRadius == null) {
      _errorMessage = 'Dữ liệu không hợp lệ!';
      notifyListeners();
      return;
    }

    // Kiểm tra bán kính trong khoảng 10 đến 200
    if (newRadius < 10 || newRadius > 200) {
      _errorMessage = 'Bán kính phải từ 10 đến 200!';
      notifyListeners();
      return;
    }

    // Nếu hợp lệ thì cập nhật bán kính
    _radius = newRadius;

    // Xóa thông báo lỗi
    _errorMessage = null;

    // Thông báo cho giao diện cập nhật
    notifyListeners();
  }
}
