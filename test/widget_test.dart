import 'package:demo_catalog/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows catalog placeholder', (tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Catalog'), findsOneWidget);
  });
}
