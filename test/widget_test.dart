import 'package:flutter_test/flutter_test.dart';
import 'package:my_recall/app.dart';

void main() {
  testWidgets('aplikasi menampilkan nama MyRecall', (tester) async {
    await tester.pumpWidget(const MyRecallApp());
    expect(find.text('MyRecall'), findsOneWidget);
  });
}