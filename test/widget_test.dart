import 'package:flutter_test/flutter_test.dart';
import 'package:app_porsiku/main.dart';

void main() {
  testWidgets('app launches and shows home screen', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('NutriLokal'), findsOneWidget);
  });
}
