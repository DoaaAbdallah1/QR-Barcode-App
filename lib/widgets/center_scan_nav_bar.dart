import 'package:flutter/material.dart';
import '../core/localization/l10n_ext.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class CenterScanNavBar extends StatelessWidget {
  const CenterScanNavBar(
      {super.key,
      required this.index,
      required this.onTab,
      required this.onScan});
  final int index;
  final ValueChanged<int> onTab;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = context.l10n;
    Widget item(int i, IconData icon, String label) => Expanded(
          child: InkWell(
            onTap: () => onTab(i),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, color: index == i ? cs.primary : cs.onSurfaceVariant),
              Text(label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: index == i ? cs.primary : cs.onSurfaceVariant)),
            ]),
          ),
        );
    return Container(
      decoration: BoxDecoration(
          color: cs.surface,
          border: Border(top: BorderSide(color: cs.outline))),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Row(children: [
                  item(0, Iconsax.home_2_copy, l.home),
                  const SizedBox(width: 84),
                  item(1, Iconsax.clock_copy, l.history),
                ]),
                PositionedDirectional(
                  top: -26,
                  child: Material(
                    color: cs.primary,
                    shape: CircleBorder(
                        side: BorderSide(color: cs.surface, width: 5)),
                    elevation: 4,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onScan,
                      child: SizedBox(
                          width: 64,
                          height: 64,
                          child: Icon(Iconsax.scanner_copy,
                              color: cs.onPrimary,
                              size: 30,
                              semanticLabel: l.scan)),
                    ),
                  ),
                ),
              ]),
        ),
      ),
    );
  }
}
