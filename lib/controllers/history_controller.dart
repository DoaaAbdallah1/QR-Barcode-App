import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/code_item_model.dart';

class HistoryController extends ChangeNotifier {
  List<CodeItemModel> items = [];
  CodeFormatEnum selectedFormat = CodeFormatEnum.qr;
  int tabIndex = 0;

  Future<void> load() async {
    final s = (await SharedPreferences.getInstance()).getString('history');
    if (s != null) items = CodeItemModel.decodeList(s);
    notifyListeners();
  }

  Future<void> _persist() async =>
      (await SharedPreferences.getInstance()).setString('history', CodeItemModel.encodeList(items));

  Future<void> add(String content, CodeCategoryEnum cat, CodeFormatEnum fmt, {required bool scanned}) async {
    items.insert(0, CodeItemModel(id: DateTime.now().microsecondsSinceEpoch.toString(), content: content,
        category: cat, format: fmt, createdAt: DateTime.now(), scanned: scanned));
    notifyListeners();
    await _persist();
  }

  Future<void> remove(String id) async {
    items.removeWhere((e) => e.id == id);
    notifyListeners();
    await _persist();
  }

  void setFormat(CodeFormatEnum f) { selectedFormat = f; notifyListeners(); }
  void setTab(int i) { tabIndex = i; notifyListeners(); }
}
