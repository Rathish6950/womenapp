import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/app/women_scope_app.dart';

void main() {
  testWidgets('shows the WomenScope home screen', (tester) async {
    await tester.pumpWidget(const WomenScopeApp());

    expect(find.text('WomenScope'), findsOneWidget);
    expect(find.text('Your health, in focus.'), findsOneWidget);
    expect(find.text('A space made for you'), findsOneWidget);
  });
}
