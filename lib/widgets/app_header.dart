import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/app_controller.dart';
import '../core/localization/l10n_ext.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

/// Sits on the curved primary-colored header, so it uses onPrimary.
class AppHeader extends StatelessWidget {
  const AppHeader({super.key});
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final app = context.watch<AppController>();
    final l = context.l10n;
    final t = Theme.of(context).textTheme;
    const tight = BoxConstraints(minWidth: 38, minHeight: 38);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 24),
      child: IconTheme(
        data: IconThemeData(color: cs.onPrimary),
        child: Row(children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: cs.onPrimary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Iconsax.scan_barcode_copy,
                    color: cs.onPrimary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    l.appName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: t.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: cs.onPrimary,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: app.toggleLocale,
            style: TextButton.styleFrom(
                foregroundColor: cs.onPrimary,
                minimumSize: const Size(38, 38),
                padding: EdgeInsets.zero),
            child: Text(app.effectiveLang() == 'ar' ? 'EN' : 'AR',
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          IconButton(
              constraints: tight,
              padding: EdgeInsets.zero,
              tooltip: l.palette,
              onPressed: app.toggleStyle,
              icon: Icon(app.style == ThemeStyle.emerald
                  ? Iconsax.color_swatch_copy
                  : Iconsax.tree_copy)),
          IconButton(
              constraints: tight,
              padding: EdgeInsets.zero,
              tooltip: l.theme,
              onPressed: () => app.toggleTheme(Theme.of(context).brightness),
              icon: Icon(Theme.of(context).brightness == Brightness.dark
                  ? Iconsax.sun_1_copy
                  : Iconsax.moon_copy)),
        ]),
      ),
    );
  }
}
