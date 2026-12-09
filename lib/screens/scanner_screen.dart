import 'package:flutter/material.dart';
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
    final s = context.read<ScannerController>(); // read: called outside build
    final item = await s.handle(cap);
    if (item == null || !context.mounted) return;
    await showCodeDetails(context, item);
    s.resume();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<
        ScannerController>(); // watch: rebuild when the camera is recreated
    final cs = Theme.of(context).colorScheme;
    final l = context.l10n;
    final side =
        (MediaQuery.sizeOf(context).shortestSide * 0.7).clamp(200.0, 380.0);

    return ValueListenableBuilder<MobileScannerState>(
      valueListenable: s.camera,
      builder: (context, state, _) {
        final off = state.error != null;
        return Scaffold(
          backgroundColor: off ? cs.surface : Colors.black,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: off ? cs.onSurface : Colors.white,
            actions: [
              if (!off)
                IconButton(
                    onPressed: s.camera.toggleTorch,
                    icon: const Icon(Icons.flash_on_rounded)),
            ],
          ),
          body: Stack(fit: StackFit.expand, children: [
            MobileScanner(
              key: ValueKey(s.generation),
              controller: s.camera,
              onDetect: (c) => _onDetect(context, c),
              errorBuilder: (context, error, _) {
                final denied =
                    error.errorCode == MobileScannerErrorCode.permissionDenied;
                return _CameraOff(
                  denied: denied,
                  onRetry: denied ? s.openSettings : s.retry,
                );
              },
            ),
            if (!off) ...[
              Center(
                child: Container(
                  width: side,
                  height: side,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
              PositionedDirectional(
                start: 24,
                end: 24,
                bottom: 48,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cs.surface.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(l.scanHint, textAlign: TextAlign.center),
                ),
              ),
            ],
          ]),
        );
      },
    );
  }
}

class _CameraOff extends StatelessWidget {
  const _CameraOff({required this.denied, required this.onRetry});
  final bool denied;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final l = context.l10n;
    final mono = cs.primary == cs.secondary;

    return ColoredBox(
      color: cs.surface,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cs.primaryContainer.withValues(alpha: 0.6),
                    ),
                    child: Center(
                      child: Container(
                        width: 92,
                        height: 92,
                        decoration: BoxDecoration(
                          color: mono ? cs.secondary : cs.primaryContainer,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: cs.outline),
                        ),
                        child: Icon(Icons.no_photography_rounded,
                            size: 44,
                            color:
                                mono ? cs.onSecondary : cs.onPrimaryContainer),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(l.camOffTitle,
                      textAlign: TextAlign.center,
                      style:
                          t.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  Text(denied ? l.camDenied : l.camError,
                      textAlign: TextAlign.center,
                      style: t.bodyMedium
                          ?.copyWith(color: cs.onSurfaceVariant, height: 1.5)),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: Icon(denied
                        ? Icons.settings_rounded
                        : Icons.refresh_rounded),
                    label: Text(denied ? l.openSettings : l.retry),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.maybePop(context),
                    child: Text(l.close),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
