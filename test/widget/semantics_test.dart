import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';

import '../support/fixtures.dart';
import '../support/test_app.dart';

/// Everything a screen reader can stop at, in its order.
List<SemanticsNode> _nodes(WidgetTester tester) {
  final nodes = <SemanticsNode>[];
  void visit(SemanticsNode node) {
    nodes.add(node);
    if (node.mergeAllDescendantsIntoThisNode) return;
    node
        .debugListChildrenInOrder(DebugSemanticsDumpOrder.traversalOrder)
        .forEach(visit);
  }

  visit(
    tester.binding.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!,
  );
  return nodes;
}

List<String> _headings(WidgetTester tester) => [
  for (final node in _nodes(tester))
    if (node.getSemanticsData() case final data
        when data.flagsCollection.isHeader)
      data.label,
];

void main() {
  testWidgets('titles are headings', (tester) async {
    final handle = tester.ensureSemantics();
    for (final (location, headings) in [
      (
        '/weather/${tokyo.id}',
        [startsWith('Tokyo, '), 'Briefing', 'Next 48 hours', '16-day forecast'],
      ),
      ('/weather/${tokyo.id}/air-quality', ['Air quality', 'Pollutants']),
      (
        '/settings',
        ['Settings', 'Units', 'Appearance', 'Updates', 'Storage', 'About'],
      ),
    ]) {
      final app = await TestApp.pump(
        tester,
        platform: .iOS,
        size: const Size(390, 3000),
        location: location,
      );
      expect(_headings(tester), headings, reason: location);
      await app.close();
    }
    handle.dispose();
  });

  testWidgets('a title is read before its text', (tester) async {
    final handle = tester.ensureSemantics();
    final app = await TestApp.pump(tester, platform: .iOS);
    final labels = [for (final node in _nodes(tester)) node.label];
    expect(
      labels.indexOf('Briefing'),
      lessThan(labels.indexWhere((label) => label.startsWith('Rain expected'))),
    );
    handle.dispose();
    await app.close();
  });

  testWidgets('a tile is a single button', (tester) async {
    final handle = tester.ensureSemantics();
    final app = await TestApp.pump(
      tester,
      platform: .iOS,
      size: const Size(390, 3000),
    );
    final buttons = [
      for (final node in _nodes(tester))
        if (node.hint == 'Show details') node,
    ];
    expect(buttons, hasLength(9));
    for (final button in buttons) {
      expect(button, isSemantics(isButton: true, hasTapAction: true));
    }
    expect(buttons[1].label, startsWith('Wind\n5\nkm/h\nLight air'));
    handle.dispose();
    await app.close();
  });

  testWidgets('a screen reader follows the Tab key', (tester) async {
    final handle = tester.ensureSemantics();
    final app = await TestApp.pump(
      tester,
      platform: .windows,
      size: TestApp.desktop,
      places: const SavedPlaces(cities: [tokyo]),
    );
    final heard = <String>[];
    for (var i = 0; i < 7; i++) {
      await tester.sendKeyEvent(.tab);
      await tester.pump();
      final focused = _nodes(tester)
          .singleWhere((node) => node.flagsCollection.isFocused == .isTrue);
      heard.add(
        focused.label.isEmpty ? focused.tooltip : focused.label.split(',')[0],
      );
    }
    expect(heard, [
      'Search for a city',
      'Use my location',
      'Tokyo',
      'Settings',
      'Refresh',
      'Now: 5°',
      'Today',
    ]);
    handle.dispose();
    await app.close();
  });
}
