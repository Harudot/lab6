import 'package:flutter_test/flutter_test.dart';
import 'package:lab6/main.dart';

void main() {
  testWidgets('Бараа сонгоод жагсаалт руу буцах', (tester) async {
    await tester.pumpWidget(const MyApp());
    for (final name in ['Дэвтэр', 'Үзэг', 'Усны сав', 'Үүргэвч']) {
      expect(find.text(name), findsOneWidget);
    }
    await tester.tap(find.text('Үзэг'));
    await tester.pumpAndSettle();
    expect(find.text('Үзэг'), findsOneWidget);
    expect(find.text('2500 ₮'), findsOneWidget);
    expect(find.text('Нарийн хошуутай, цэнхэр бэхтэй үзэг.'), findsOneWidget);
    await tester.tap(find.byTooltip('Буцах'));
    await tester.pumpAndSettle();
    expect(find.text('Барааны жагсаалт'), findsOneWidget);
  });
}
