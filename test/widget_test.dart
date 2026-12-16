import 'package:flutter_test/flutter_test.dart';
import 'package:notah_gold/app.dart';

void main() {
  testWidgets('renders Notah Gold dashboard', (tester) async {
    await tester.pumpWidget(const NotahGoldApp());
    expect(find.text('صباح الخير'), findsOneWidget);
    expect(find.text('مرحبًا بك في نوتة جولد'), findsOneWidget);
  });
}
