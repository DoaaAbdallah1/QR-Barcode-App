import 'dart:convert';

enum CodeFormatEnum { qr, barcode }

enum CodeCategoryEnum {
  event(['fEventTitle', 'fEventPlace']),
  url(['fUrl']),
  phone(['fPhone']),
  wifi(['fSsid', 'fPassword']),
  text(['fText']),
  location(['fMapLink', 'fLat', 'fLng']);

  const CodeCategoryEnum(this.fieldKeys);
  final List<String> fieldKeys;

  /// Guess a category from raw scanned content.
  static CodeCategoryEnum detect(String v) {
    final s = v.trim().toLowerCase();
    if (s.startsWith('http://') || s.startsWith('https://')) return url;
    if (s.startsWith('tel:')) return phone;
    if (s.startsWith('wifi:')) return wifi;
    if (s.startsWith('geo:')) return location;
    if (s.startsWith('begin:vevent')) return event;
    return text;
  }
}

class CodeItemModel {
  final String id, content;
  final CodeCategoryEnum category;
  final CodeFormatEnum format;
  final DateTime createdAt;
  final bool scanned;

  const CodeItemModel({required this.id, required this.content, required this.category,
      required this.format, required this.createdAt, required this.scanned});

  Map<String, dynamic> toJson() => {'id': id, 'content': content, 'category': category.name,
      'format': format.name, 'createdAt': createdAt.toIso8601String(), 'scanned': scanned};

  factory CodeItemModel.fromJson(Map<String, dynamic> j) => CodeItemModel(
      id: j['id'], content: j['content'], category: CodeCategoryEnum.values.byName(j['category']),
      format: CodeFormatEnum.values.byName(j['format']), createdAt: DateTime.parse(j['createdAt']), scanned: j['scanned']);

  static String encodeList(List<CodeItemModel> l) => jsonEncode(l.map((e) => e.toJson()).toList());
  static List<CodeItemModel> decodeList(String s) =>
      (jsonDecode(s) as List).map((e) => CodeItemModel.fromJson(e)).toList();
}
