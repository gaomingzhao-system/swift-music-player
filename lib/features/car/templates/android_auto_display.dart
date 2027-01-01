import 'package:flutter/foundation.dart';
import 'package:flutter_carplay/controllers/android_auto_controller.dart';
import 'package:flutter_carplay/flutter_carplay.dart';
import 'package:tempo_weather_app/features/car/car_display.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';

/// Draws pages with the templates of Android Auto.
final class AndroidAutoDisplay(final CarChannel _channel)
    implements CarDisplay {
  final FlutterAndroidAuto _auto = FlutterAndroidAuto();

  /// The page that was opened last.
  String? _openId;

  @override
  Future<void> watch(ValueChanged<bool> onChange) async {
    _auto.addListenerOnConnectionChange(
      (status) => onChange(status == .connected),
    );
    // The plugin reports changes only. A car that started the app was there
    // before this could listen.
    if (await _channel.isConnected()) onChange(true);
  }

  @override
  Future<void> showOverview(
    CarPage page, {
    required String refreshLabel,
    required VoidCallback onRefresh,
    required Future<void> Function(String placeId) onOpen,
  }) async {
    final sections = [
      for (final section in page.sections)
        AAListSection(
          title: section.title,
          items: [
            for (final (i, row) in section.rows.indexed)
              _itemOf(row, note: i == 0 ? section.note : null, onOpen: onOpen),
          ],
        ),
    ];
    if (FlutterAndroidAutoController.currentRootTemplate case final root?) {
      await _auto.updateListTemplateSections(
        elementId: root.uniqueId,
        sections: sections,
      );
      return;
    }
    await FlutterAndroidAuto.setRootTemplate(
      template: AAListTemplate(
        title: page.title,
        sections: sections,
        emptyViewTitleVariants: ['${page.emptyTitle}\n${page.emptyHint}'],
      ),
    );
    await _channel.addRefreshButton(refreshLabel, onRefresh);
  }

  @override
  Future<void> open(CarPage page) async {
    final template = _paneOf(page);
    _openId = template.uniqueId;
    await FlutterAndroidAuto.push(template: template);
  }

  @override
  Future<bool> update(CarPage page) async {
    final isOpen = FlutterAndroidAutoController.templateHistory.any(
      (template) => template.uniqueId == _openId,
    );
    if (!isOpen) return false;
    return await FlutterAndroidAuto.updatePaneTemplate(
      template: _paneOf(page, id: _openId),
    );
  }

  /// The [note] goes to the end of a row, because the title of a section has
  /// to stay as it is.
  static AAListItem _itemOf(
    CarRow row, {
    required String? note,
    required Future<void> Function(String placeId) onOpen,
  }) => AAListItem(
    id: row.id,
    title: row.title,
    subtitle: [row.detail, ?note].join(' · '),
    image: row.image,
    isBrowsable: true,
    onPress: (complete, _) async {
      try {
        if (row.opensPlaceId case final id?) await onOpen(id);
      } finally {
        complete();
      }
    },
  );

  static AAPaneTemplate _paneOf(CarPage page, {String? id}) => AAPaneTemplate(
    id: id,
    title: page.title,
    items: [
      for (final section in page.sections)
        for (final row in section.rows)
          AAPaneItem(title: row.title, detail: row.detail),
    ],
  );
}
