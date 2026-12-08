import 'package:intl/intl.dart';
import '../models/code_item_model.dart';

class DetailEntry {
  const DetailEntry(this.labelKey, this.value, {this.link});
  final String labelKey, value;
  final Uri? link;
}

/// Turns raw payloads back into human-readable, un-truncated details.
class CodeDetailsParser {
  static String _unescape(String s) => s.replaceAllMapped(RegExp(r'\\(.)'), (m) => m[1] == 'n' ? '\n' : m[1]!);

  static List<DetailEntry> parse(CodeItemModel item, String locale) {
    final c = item.content;
    switch (item.category) {
      case CodeCategoryEnum.url:
        return [DetailEntry('fUrl', c, link: Uri.tryParse(c))];
      case CodeCategoryEnum.location:
        return [DetailEntry('fMapLink', c, link: Uri.tryParse(c))];
      case CodeCategoryEnum.phone:
        final n = c.substring(4);
        return [DetailEntry('fPhone', n, link: Uri.tryParse('tel:$n'))];
      case CodeCategoryEnum.wifi:
        final body = c.replaceFirst(RegExp('^WIFI:', caseSensitive: false), '');
        final m = {for (final x in RegExp(r'([A-Z]):((?:\\.|[^;\\])*);').allMatches(body)) x[1]!: _unescape(x[2]!)};
        final out = [
          if (m['S'] != null) DetailEntry('fSsid', m['S']!),
          if (m['P'] != null) DetailEntry('fPassword', m['P']!),
        ];
        return out.isEmpty ? [DetailEntry('dContent', c)] : out;
      case CodeCategoryEnum.event:
        final f = <String, String>{};
        for (final line in c.split(RegExp(r'\r?\n'))) {
          final i = line.indexOf(':');
          if (i > 0) f[line.substring(0, i)] = _unescape(line.substring(i + 1));
        }
        String? d(String? v) {
          if (v == null) return null;
          try {
            return DateFormat.yMMMEd(locale).add_jm().format(DateFormat("yyyyMMdd'T'HHmmss").parse(v));
          } catch (_) { return v; }
        }
        final out = [
          if (f['SUMMARY'] != null) DetailEntry('fEventTitle', f['SUMMARY']!),
          if (f['LOCATION'] != null) DetailEntry('fEventPlace', f['LOCATION']!),
          if (d(f['DTSTART']) != null) DetailEntry('fStartDate', d(f['DTSTART'])!),
          if (d(f['DTEND']) != null) DetailEntry('fEndDate', d(f['DTEND'])!),
        ];
        return out.isEmpty ? [DetailEntry('dContent', c)] : out;
      case CodeCategoryEnum.text:
        return [DetailEntry('dContent', c)];
    }
  }
}
