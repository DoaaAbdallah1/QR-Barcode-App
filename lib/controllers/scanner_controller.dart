import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/code_item_model.dart';
import 'history_controller.dart';

class ScannerController extends ChangeNotifier with WidgetsBindingObserver {
  ScannerController(this._history) {
    WidgetsBinding.instance.addObserver(this);
  }

  final HistoryController _history;
  late MobileScannerController camera = _create();
  int generation = 0; // changes whenever the camera is rebuilt
  bool _busy = false;
  bool _awaitingSettings = false; // true after sending the user to app settings

  MobileScannerController _create() => MobileScannerController(
        detectionSpeed: DetectionSpeed.noDuplicates,
        formats: const [
          BarcodeFormat.qrCode, BarcodeFormat.code128, BarcodeFormat.code39,
          BarcodeFormat.ean13, BarcodeFormat.ean8, BarcodeFormat.upcA,
        ],
      );

  /// Replaces the camera with a fresh one so a stale error state can't linger.
  void _recreateCamera() {
    final old = camera;
    camera = _create();
    generation++;
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state != AppLifecycleState.resumed) return;
    // Only act when returning from settings, or when the camera isn't running.
    if (!_awaitingSettings && camera.value.isRunning) return;

    // Android can take a moment to report the new permission state.
    for (var i = 0; i < 5; i++) {
      await Future.delayed(const Duration(milliseconds: 300));
      final granted = await Permission.camera.isGranted;
      debugPrint('resume check #$i, camera granted: $granted');
      if (granted) {
        _awaitingSettings = false;
        _recreateCamera();
        return;
      }
    }
  }

    Future<void> retry() async {
    try {
      var status = await Permission.camera.status;
      debugPrint('retry: status = $status');

      if (status.isGranted) {
        _awaitingSettings = false;
        _recreateCamera();
        return;
      }

      if (!status.isPermanentlyDenied && !status.isRestricted) {
        status = await Permission.camera.request().timeout(
              const Duration(seconds: 3),
              onTimeout: () => PermissionStatus.denied,
            );
        debugPrint('retry: after request = $status');
      }

      if (status.isGranted) {
        _awaitingSettings = false;
        _recreateCamera();
        return;
      }

      _awaitingSettings = true;
      final opened = await openAppSettings();
      debugPrint('retry: openAppSettings -> $opened');
    } catch (e, st) {
      debugPrint('retry failed: $e\n$st');
    }
  }

    /// Goes straight to app settings (used when the screen says "Open settings").
  Future<void> openSettings() async {
    _awaitingSettings = true;
    await openAppSettings();
  }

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
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    camera.dispose();
    super.dispose();
  }
}