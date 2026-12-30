import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:womenscope/app/women_scope_app.dart';
import 'package:womenscope/core/branding/women_scope_logo.dart';
import 'package:womenscope/core/theme/app_theme.dart';
import 'package:womenscope/features/home/presentation/home_page.dart';

void main() {
  testWidgets('shows the compact WomenScope home screen', (tester) async {
    _setViewport(tester, const Size(390, 844));
    await tester.pumpWidget(const WomenScopeApp());

    expect(find.byType(WomenScopeLogo), findsOneWidget);
    expect(find.byKey(const ValueKey('home-layout-compact')), findsOneWidget);
    expect(find.text('A clearer view of your wellbeing.'), findsOneWidget);
    expect(find.text('A space made for you'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final viewport in [const Size(900, 400), const Size(900, 1200)]) {
    testWidgets(
      'adapts to ${viewport.width} by ${viewport.height}',
      (tester) async {
        _setViewport(tester, viewport);
        await tester.pumpWidget(const WomenScopeApp());

        expect(
          find.byKey(const ValueKey('home-layout-expanded')),
          findsOneWidget,
        );
        expect(find.text('A clearer view of your wellbeing.'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('keeps content readable with larger system text', (tester) async {
    const viewport = Size(360, 640);
    _setViewport(tester, viewport);
    await _pumpHomeWithTextScale(tester, viewport);

    expect(find.byKey(const ValueKey('home-layout-compact')), findsOneWidget);
    expect(find.text('A clearer view of your wellbeing.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('stacks content for larger text on a tablet', (tester) async {
    const viewport = Size(900, 1200);
    _setViewport(tester, viewport);
    await _pumpHomeWithTextScale(tester, viewport);

    expect(find.byKey(const ValueKey('home-layout-compact')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

void _setViewport(WidgetTester tester, Size size) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _pumpHomeWithTextScale(
  WidgetTester tester,
  Size viewport,
) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: MediaQuery(
        data: MediaQueryData(
          size: viewport,
          devicePixelRatio: 1,
          textScaler: TextScaler.linear(2),
        ),
        child: const HomePage(),
      ),
    ),
  );
}
