
import 'package:flutter_test/flutter_test.dart';
import 'package:lab01_basic_widgets/main.dart';

void main() {
  testWidgets('Lab 01 - MyApp builds successfully',
          (WidgetTester tester) async {

        // Khởi chạy ứng dụng
        await tester.pumpWidget(const MyApp());

        // Kiểm tra ứng dụng được khởi tạo thành công
        expect(find.byType(MyApp), findsOneWidget);

        // Kiểm tra không có lỗi khi xây dựng giao diện
        expect(tester.takeException(), isNull);
      });
}
