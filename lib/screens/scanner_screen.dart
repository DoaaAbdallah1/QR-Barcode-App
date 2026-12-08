import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import '../controllers/history_controller.dart';
import '../controllers/scanner_controller.dart';
import '../core/localization/l10n_ext.dart';
import '../widgets/code_details_sheet.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (c) => ScannerController(c.read<HistoryController>()),
        child: const _View(),
      );
}

class _View extends StatelessWidget {
  const _View();

  Future<void> _onDetect(BuildContext context, BarcodeCapture cap) async {
    final s = context.read<ScannerController>();
    final item = await s.handle(cap);
    if (item == null || !context.mounted) return;
    await showCodeDetails(context, item);
    s.resume();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.read<ScannerController>();
    final cs = Theme.of(context).colorScheme;
    final side = (MediaQuery.sizeOf(context).shortestSide * 0.7).clamp(200.0, 380.0);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.transparent, foregroundColor: Colors.white,
          actions: [IconButton(onPressed: s.camera.toggleTorch, icon: const Icon(Icons.flash_on_rounded))]),
      extendBodyBehindAppBar: true,
      body: Stack(fit: StackFit.expand, children: [
        MobileScanner(controller: s.camera, onDetect: (c) => _onDetect(context, c)),
        Center(child: Container(width: side, height: side,
            decoration: BoxDecoration(border: Border.all(color: Colors.white, width: 3), borderRadius: BorderRadius.circular(24)))),
        PositionedDirectional(
          start: 24, end: 24, bottom: 48,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: cs.surface.withOpacity(0.85), borderRadius: BorderRadius.circular(14)),
            child: Text(context.l10n.scanHint, textAlign: TextAlign.center),
          ),
        ),
      ]),
    );
  }
}
