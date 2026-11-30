import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_novel_app/main.dart';

void main() {
  testWidgets('App renders successfully smoke test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: NovelApp()));
    expect(find.byType(NovelApp), findsOneWidget);
  });
}
