import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:marabu_bridge/app.dart';
import 'package:marabu_bridge/models/bridge_item.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('MarabuBridge app shell renders navigation', (tester) async {
    await tester.pumpWidget(const MarabuBridgeApp());
    await tester.pumpAndSettle();

    expect(find.text('MarabuBridge'), findsWidgets);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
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
