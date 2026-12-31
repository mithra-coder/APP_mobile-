import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:marabu_bridge/app.dart';
import 'package:marabu_bridge/core/app_constants.dart';
import 'package:marabu_bridge/models/bridge_item.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Splash screen shows logo, name, and tagline then opens app',
      (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp());
    await tester.pump();

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.tap(find.text(AppConstants.appName));
    await tester.pumpAndSettle();

    expect(find.text('Vanakkam · Namaste'), findsOneWidget);
    expect(find.text('Browse by Theme'), findsOneWidget);
  });

  testWidgets('MarabuBridge heritage shell renders navigation and greeting',
      (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp(showSplash: false));
    await tester.pumpAndSettle();

    expect(find.text('MarabuBridge'), findsWidgets);
    expect(find.text('Vanakkam · Namaste'), findsOneWidget);
    expect(find.text('Browse by Theme'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('Exploring, filtering, and bookmarking updates Saved tab',
      (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp(showSplash: false));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();

    expect(find.text('Kolam & Rangoli'), findsOneWidget);

    await tester.tap(find.text('Crafts'));
    await tester.pumpAndSettle();

    expect(find.text('Kanchipuram Silk Weaves'), findsOneWidget);
    expect(find.text('Kolam & Rangoli'), findsNothing);

    await tester.tap(find.byTooltip('Save story').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Kanchipuram Silk Weaves'), findsOneWidget);
  });

  test('BridgeItem JSON list round-trip', () {
    final item = BridgeItem(
      id: 'item-1',
      title: 'Sample Entry',
      category: 'Heritage',
      summary: 'Offline serialization check',
      createdAt: DateTime.utc(2026, 12, 31),
    );

    final encoded = BridgeItem.encodeList([item]);
    final decoded = BridgeItem.decodeList(encoded);

    expect(decoded, hasLength(1));
    expect(decoded.first.id, item.id);
    expect(decoded.first.title, item.title);
    expect(decoded.first.category, item.category);
    expect(decoded.first.summary, item.summary);
    expect(decoded.first.createdAt, item.createdAt);
  });
}
