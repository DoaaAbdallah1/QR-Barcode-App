import 'package:intl/intl.dart';

class PayloadResult {
  const PayloadResult.ok(this.data) : errorKey = null;
  const PayloadResult.err(this.errorKey) : data = null;
  final String? data;
  final String? errorKey;
}

/// Validates input and builds real, scanner-recognised payloads.
class PayloadBuilder {
  static final _icsDate = DateFormat("yyyyMMdd'T'HHmmss");
  static final _scheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.\-]*://');

  static String _ics(String s) => s.replaceAll('\\', '\\\\').replaceAll(';', '\\;').replaceAll(',', '\\,').replaceAll('\n', '\\n');
  static String _wifi(String s) => s.replaceAllMapped(RegExp(r'[\\;,:"]'), (m) => '\\${m[0]}');

  static Uri? _webUri(String raw) {
    var s = raw.trim();
    if (s.isEmpty) return null;
    if (!_scheme.hasMatch(s)) s = 'https://$s';
    final u = Uri.tryParse(s);
    if (u == null || u.host.isEmpty || !u.host.contains('.')) return null;
    return u;
  }

  static bool isMapUri(Uri u) {
    final h = u.host.toLowerCase(), p = u.path.toLowerCase();
    return h == 'maps.apple.com' || h == 'maps.app.goo.gl' || (h == 'goo.gl' && p.startsWith('/maps')) ||
        (h.contains('google.') && (p.startsWith('/maps') || h.startsWith('maps.')));
  }

  static PayloadResult url(String raw) {
    if (raw.trim().isEmpty) return const PayloadResult.err('errRequired');
    final u = _webUri(raw);
    return u == null ? const PayloadResult.err('errUrl') : PayloadResult.ok(u.toString());
  }

  static PayloadResult phone(String raw) {
    final n = raw.replaceAll(RegExp(r'[^\d+]'), '');
    if (raw.trim().isEmpty) return const PayloadResult.err('errRequired');
    return RegExp(r'^\+?\d{5,15}$').hasMatch(n) ? PayloadResult.ok('tel:$n') : const PayloadResult.err('errPhone');
  }

  static PayloadResult wifi(String ssid, String pass) {
    if (ssid.trim().isEmpty) return const PayloadResult.err('errRequired');
    return PayloadResult.ok(pass.isEmpty
        ? 'WIFI:T:nopass;S:${_wifi(ssid.trim())};;'
        : 'WIFI:T:WPA;S:${_wifi(ssid.trim())};P:${_wifi(pass)};;');
  }

  static PayloadResult text(String raw) =>
      raw.trim().isEmpty ? const PayloadResult.err('errRequired') : PayloadResult.ok(raw.trim());

  static PayloadResult location(String link, String lat, String lng) {
    if (link.trim().isNotEmpty) {
      final u = _webUri(link);
      return (u != null && isMapUri(u)) ? PayloadResult.ok(u.toString()) : const PayloadResult.err('errMap');
    }
    final la = double.tryParse(lat.trim().replaceAll(',', '.')), lo = double.tryParse(lng.trim().replaceAll(',', '.'));
    if (la == null || lo == null || la.abs() > 90 || lo.abs() > 180) return const PayloadResult.err('errMap');
    return PayloadResult.ok('https://www.google.com/maps/search/?api=1&query=$la,$lo');
  }

  static PayloadResult event(String title, String place, DateTime? start, DateTime? end) {
    if (title.trim().isEmpty) return const PayloadResult.err('errRequired');
    if (start == null) return const PayloadResult.err('errStart');
    final e = end ?? start.add(const Duration(hours: 1));
    if (!e.isAfter(start)) return const PayloadResult.err('errEnd');
    final now = DateTime.now();
    return PayloadResult.ok([
      'BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//CodeStudio//EN', 'BEGIN:VEVENT',
      'UID:${now.microsecondsSinceEpoch}@codestudio', 'DTSTAMP:${_icsDate.format(now.toUtc())}Z',
      'SUMMARY:${_ics(title.trim())}', if (place.trim().isNotEmpty) 'LOCATION:${_ics(place.trim())}',
      'DTSTART:${_icsDate.format(start)}', 'DTEND:${_icsDate.format(e)}', 'END:VEVENT', 'END:VCALENDAR',
    ].join('\r\n'));
  }
}
