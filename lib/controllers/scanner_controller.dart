import 'package:flutter/foundation.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../models/code_item_model.dart';
import 'history_controller.dart';

class ScannerController extends ChangeNotifier {
  ScannerController(this._history);
  final HistoryController _history;
  final MobileScannerController camera = MobileScannerController(detectionSpeed: DetectionSpeed.noDuplicates);
  bool _busy = false;

  /// Returns the stored item for the first valid detection, else null.
  Future<CodeItemModel?> handle(BarcodeCapture capture) async {
    if (_busy) return null;
    final b = capture.barcodes.where((e) => (e.rawValue ?? '').isNotEmpty);
    if (b.isEmpty) return null;
    _busy = true;
    final code = b.first;
    final fmt = code.format == BarcodeFormat.qrCode ? CodeFormatEnum.qr : CodeFormatEnum.barcode;
    await _history.add(code.rawValue!, CodeCategoryEnum.detect(code.rawValue!), fmt, scanned: true);
    return _history.items.first;
  }

  void resume() => _busy = false;

  @override
  void dispose() { camera.dispose(); super.dispose(); }
}
