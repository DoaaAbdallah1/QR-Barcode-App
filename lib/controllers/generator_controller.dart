import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/code_item_model.dart';
import 'code_export_service.dart';
import 'history_controller.dart';
import 'payload_builder.dart';

class GeneratorController extends ChangeNotifier {
  GeneratorController(this.category, this.format, this._history) {
    for (final k in category.fieldKeys) { fields[k] = TextEditingController(); }
  }
  final CodeCategoryEnum category;
  final CodeFormatEnum format;
  final HistoryController _history;
  final Map<String, TextEditingController> fields = {};
  final GlobalKey previewKey = GlobalKey();
  String? data, errorKey;
  DateTime? start, end;

  String _v(String k) => fields[k]!.text;

  void setStart(DateTime d) {
    start = d;
    if (end != null && !end!.isAfter(d)) end = null;
    notifyListeners();
  }

  void setEnd(DateTime d) { end = d; notifyListeners(); }

  String? formatDate(DateTime? d, String locale) =>
      d == null ? null : DateFormat.yMMMEd(locale).add_jm().format(d);

  Future<void> pasteMapLink() async {
    final t = (await Clipboard.getData('text/plain'))?.text;
    if (t != null) { fields['fMapLink']!.text = t.trim(); notifyListeners(); }
  }

  Future<void> openMaps() => launchUrl(Uri.parse('https://www.google.com/maps'), mode: LaunchMode.externalApplication);

  PayloadResult _build() => switch (category) {
        CodeCategoryEnum.url => PayloadBuilder.url(_v('fUrl')),
        CodeCategoryEnum.phone => PayloadBuilder.phone(_v('fPhone')),
        CodeCategoryEnum.wifi => PayloadBuilder.wifi(_v('fSsid'), _v('fPassword')),
        CodeCategoryEnum.text => PayloadBuilder.text(_v('fText')),
        CodeCategoryEnum.location => PayloadBuilder.location(_v('fMapLink'), _v('fLat'), _v('fLng')),
        CodeCategoryEnum.event => PayloadBuilder.event(_v('fEventTitle'), _v('fEventPlace'), start, end),
      };

  Future<void> generate() async {
    final r = _build();
    errorKey = r.errorKey;
    data = r.data;
    notifyListeners();
    if (r.data != null) await _history.add(r.data!, category, format, scanned: false);
  }

  Future<void> saveImage() => CodeExportService.saveToGallery(previewKey);
  Future<void> share() => CodeExportService.sharePng(previewKey);

  @override
  void dispose() {
    for (final c in fields.values) { c.dispose(); }
    super.dispose();
  }
}
