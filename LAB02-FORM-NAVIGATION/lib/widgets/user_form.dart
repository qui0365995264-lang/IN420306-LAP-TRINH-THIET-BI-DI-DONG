
import 'package:flutter/material.dart';

class UserForm extends StatefulWidget {
  const UserForm({super.key});

  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  // Khóa quản lý và kiểm tra Form
  final _formKey = GlobalKey<FormState>();

  // Các bộ điều khiển nhập liệu
  final TextEditingController _lastNameController =
  TextEditingController();

  final TextEditingController _firstNameController =
  TextEditingController();

  final TextEditingController _birthDateController =
  TextEditingController();

  // Dữ liệu giới tính, tuổi và ngày sinh
  String? _gender;
  double _age = 18;
  DateTime? _birthDate;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  // Mở hộp thoại chọn ngày sinh
  Future<void> _selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2005, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'CHỌN NGÀY SINH',
      cancelText: 'HỦY',
      confirmText: 'CHỌN',
    );

    if (pickedDate != null) {
      setState(() {
        _birthDate = pickedDate;

        _birthDateController.text =
        '${pickedDate.day.toString().padLeft(2, '0')}/'
            '${pickedDate.month.toString().padLeft(2, '0')}/'
            '${pickedDate.year}';
      });
    }
  }

  // Xóa toàn bộ dữ liệu trong Form
  void _resetForm() {
    _formKey.currentState?.reset();

    _lastNameController.clear();
    _firstNameController.clear();
    _birthDateController.clear();

    setState(() {
      _gender = null;
      _age = 18;
      _birthDate = null;
    });
  }

  // Kiểm tra và gửi dữ liệu Form
  Future<void> _submitForm() async {
    // Kiểm tra các trường có Validator
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Kiểm tra giới tính
    if (_gender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn giới tính!'),
        ),
      );
      return;
    }

    // Kiểm tra ngày sinh
    if (_birthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn ngày sinh!'),
        ),
      );
      return;
    }

    // Lưu dữ liệu trước khi hiển thị hộp thoại
    final String lastName = _lastNameController.text.trim();
    final String firstName = _firstNameController.text.trim();
    final String gender = _gender!;
    final int age = _age.round();
    final String birthDate = _birthDateController.text;

    // Hiển thị thông báo khi dữ liệu hợp lệ
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Chúc mừng!',
            style: TextStyle(
              color: Colors.indigo,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Bạn đã nhập thông tin thành công!'),
              const SizedBox(height: 12),
              Text('Họ: $lastName'),
              Text('Tên: $firstName'),
              Text('Giới tính: $gender'),
              Text('Độ tuổi: $age'),
              Text('Ngày sinh: $birthDate'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Đồng ý'),
            ),
          ],
        );
      },
    );

    // Xóa Form sau khi đóng hộp thoại
    if (mounted) {
      _resetForm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Họ và Tên nằm cùng một hàng
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _lastNameController,
                  decoration: const InputDecoration(
                    labelText: 'Họ',
                    hintText: 'Nhập họ',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().length <= 3) {
                      return 'Họ phải dài hơn 3 ký tự';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: TextFormField(
                  controller: _firstNameController,
                  decoration: const InputDecoration(
                    labelText: 'Tên',
                    hintText: 'Nhập tên',
                    prefixIcon: Icon(Icons.person_outline),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null ||
                        value.trim().length <= 3) {
                      return 'Tên phải dài hơn 3 ký tự';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Chọn giới tính
          const Text(
            'Giới tính',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          RadioListTile<String>(
            title: const Text('Nam'),
            value: 'Nam',
            groupValue: _gender,
            onChanged: (value) {
              setState(() {
                _gender = value;
              });
            },
            contentPadding: EdgeInsets.zero,
          ),

          RadioListTile<String>(
            title: const Text('Nữ'),
            value: 'Nữ',
            groupValue: _gender,
            onChanged: (value) {
              setState(() {
                _gender = value;
              });
            },
            contentPadding: EdgeInsets.zero,
          ),

          const SizedBox(height: 10),

          // Chọn độ tuổi từ 0 đến 100
          Text(
            'Độ tuổi: ${_age.round()}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          Slider(
            value: _age,
            min: 0,
            max: 100,
            divisions: 100,
            label: _age.round().toString(),
            activeColor: Colors.indigo,
            onChanged: (value) {
              setState(() {
                _age = value;
              });
            },
          ),

          const SizedBox(height: 15),

          // Chọn ngày sinh bằng DatePicker
          TextFormField(
            controller: _birthDateController,
            readOnly: true,
            onTap: _selectDate,
            decoration: const InputDecoration(
              labelText: 'Ngày sinh',
              hintText: 'Chọn ngày sinh',
              prefixIcon: Icon(Icons.calendar_month),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Vui lòng chọn ngày sinh';
              }
              return null;
            },
          ),

          const SizedBox(height: 25),

          // Nút gửi thông tin
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submitForm,
              icon: const Icon(Icons.check),
              label: const Text('GỬI THÔNG TIN'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 15,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Nút xóa dữ liệu
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _resetForm,
              icon: const Icon(Icons.refresh),
              label: const Text('LÀM MỚI FORM'),
            ),
          ),
        ],
      ),
    );
  }
}
