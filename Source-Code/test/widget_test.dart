import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/app/women_scope_app.dart';
import 'package:womenscope/core/branding/women_scope_logo.dart';

void main() {
  testWidgets('shows the WomenScope home screen', (tester) async {
    await tester.pumpWidget(const WomenScopeApp());

    expect(find.byType(WomenScopeLogo), findsOneWidget);
    expect(find.text('A clearer view of your wellbeing.'), findsOneWidget);
    expect(find.text('A space made for you'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
