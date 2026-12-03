import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/main.dart';

void main() {
  testWidgets('home screen renders the latest news', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NewsApp());
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Latest News'), findsOneWidget);
    expect(find.text('Good morning, Arafa'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
