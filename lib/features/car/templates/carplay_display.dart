import 'package:flutter/foundation.dart';
import 'package:flutter_carplay/controllers/carplay_controller.dart';
import 'package:flutter_carplay/flutter_carplay.dart';
import 'package:tempo_weather_app/features/car/car_display.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';

/// Draws pages with the templates of CarPlay.
final class CarPlayDisplay(final CarChannel _channel) implements CarDisplay {
  final FlutterCarplay _carPlay = FlutterCarplay();

  /// The page that was opened last.
  String? _openId;

  @override
  void watch(ValueChanged<bool> onChange) =>
      _carPlay.addListenerOnConnectionChange(
        (status) => onChange(status == .connected),
      );

  @override
  Future<void> showOverview(
    CarPage page, {
    required String refreshLabel,
    required VoidCallback onRefresh,
    required Future<void> Function(String placeId) onOpen,
  }) async {
    final sections = [
      for (final section in page.sections)
        CPListSection(
          header: [section.title, ?section.note].join(' · '),
          // The letters of an A to Z index, next to two sections.
          sectionIndexEnabled: false,
          items: [for (final row in section.rows) _itemOf(row, onOpen)],
        ),
    ];
    if (FlutterCarPlayController.currentRootTemplate case final root?) {
      await _carPlay.updateListTemplateSections(
        elementId: root.uniqueId,
        sections: sections,
      );
      return;
    }
    await FlutterCarplay.setRootTemplate(
      rootTemplate: CPListTemplate(
        title: page.title,
        sections: sections,
        emptyViewTitleVariants: [page.emptyTitle],
        emptyViewSubtitleVariants: [page.emptyHint],
      ),
      animated: false,
    );
    await _channel.addRefreshButton(refreshLabel, onRefresh);
  }

  @override
  Future<void> open(CarPage page) async {
    final template = CPInformationTemplate(
      title: page.title,
      layout: .twoColumn,
      informationItems: _informationOf(page),
      actions: [],
    );
    _openId = template.uniqueId;
    await FlutterCarplay.push(template: template);
  }

  @override
  Future<bool> update(CarPage page) async {
    final template = FlutterCarPlayController.templateHistory
        .where((template) => template.uniqueId == _openId)
        .firstOrNull;
    if (template == null) return false;
    await _carPlay.updateInformationTemplateItems(
      elementId: template.uniqueId,
      items: _informationOf(page),
    );
    return true;
  }

  static CPListItem _itemOf(
    CarRow row,
    Future<void> Function(String placeId) onOpen,
  ) => CPListItem(
    id: row.id,
    text: row.title,
    detailText: row.detail,
    image: row.image,
    accessoryType: .disclosureIndicator,
    onPress: (complete, _) async {
      try {
        if (row.opensPlaceId case final id?) await onOpen(id);
      } finally {
        complete();
      }
    },
  );

  static List<CPInformationItem> _informationOf(CarPage page) => [
    for (final section in page.sections)
      for (final row in section.rows)
        CPInformationItem(title: row.title, detail: row.detail),
  ];
}
