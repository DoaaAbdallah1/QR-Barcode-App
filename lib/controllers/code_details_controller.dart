import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/code_item_model.dart';
import 'code_details_parser.dart';
import 'code_export_service.dart';
import 'history_controller.dart';

class CodeDetailsController {
  CodeDetailsController(this.item, this._history);
  final CodeItemModel item;
  final HistoryController _history;
  final GlobalKey previewKey = GlobalKey();

  List<DetailEntry> entries(String locale) => [
        ...CodeDetailsParser.parse(item, locale),
        DetailEntry('dCreated', DateFormat.yMMMMEEEEd(locale).add_jms().format(item.createdAt)),
      ];

  Future<void> copy() => CodeExportService.copy(item.content);
  Future<void> share() => CodeExportService.sharePng(previewKey);
  Future<void> saveImage() => CodeExportService.saveToGallery(previewKey);
  Future<void> delete() => _history.remove(item.id);
  Future<void> open(Uri u) => launchUrl(u, mode: LaunchMode.externalApplication);
}
