import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/history_controller.dart';
import '../core/localization/l10n_ext.dart';
import '../core/theme/responsive.dart';
import '../models/code_item_model.dart';
import '../widgets/app_header.dart';
import '../widgets/category_card.dart';
import '../widgets/code_details_sheet.dart';
import '../widgets/category_icons.dart';
import '../widgets/center_scan_nav_bar.dart';
import '../widgets/history_item_tile.dart';
import '../widgets/promo_banner.dart';
import '../widgets/responsive_wrapper.dart';
import 'generator_screen.dart';
import 'scanner_screen.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final h = context.watch<HistoryController>();
    return Scaffold(
      body: Column(children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(32))),
          child: SafeArea(
              bottom: false,
              child: const ResponsiveWrapper(child: AppHeader())),
        ),
        Expanded(
            child: ResponsiveWrapper(
                child: h.tabIndex == 0
                    ? const _HomeTab()
                    : const _HistoryList(limit: null))),
      ]),
      bottomNavigationBar: CenterScanNavBar(
        index: h.tabIndex,
        onTab: h.setTab,
        onScan: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const ScannerScreen())),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab();
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final h = context.watch<HistoryController>();
    final cols = Responsive.gridColumns(MediaQuery.sizeOf(context).width);
    return ListView(padding: const EdgeInsets.all(16), children: [
      SegmentedButton<CodeFormatEnum>(
        showSelectedIcon: false,
        segments: [
          ButtonSegment(
              value: CodeFormatEnum.qr,
              label: Text(
                l.qrCode,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              icon: const Icon(
                Iconsax.scan_barcode_copy,
              )),
          ButtonSegment(
              value: CodeFormatEnum.barcode,
              label: Text(
                l.barcode,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              icon: const Icon(
                Iconsax.barcode_copy,
              )),
        ],
        selected: {h.selectedFormat},
        onSelectionChanged: (s) => h.setFormat(s.first),
      ),
      const SizedBox(height: 16),
      GridView.count(
        crossAxisCount: cols,
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1,
        children: [
          for (final c in CodeCategoryEnum.values)
            CategoryCard(
                icon: iconForCategory(c),
                label: l.categoryName(c),
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => GeneratorScreen(
                            category: c, format: h.selectedFormat)))),
        ],
      ),
      const SizedBox(height: 20),
      const PromoBanner(),
      const SizedBox(height: 20),
      Row(children: [
        Expanded(
            child: Text(l.recent,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700))),
        TextButton(onPressed: () => h.setTab(1), child: Text(l.seeAll)),
      ]),
      const _HistoryList(limit: 4, embedded: true),
    ]);
  }
}

class _HistoryList extends StatelessWidget {
  const _HistoryList({required this.limit, this.embedded = false});
  final int? limit;
  final bool embedded;
  @override
  Widget build(BuildContext context) {
    final h = context.watch<HistoryController>();
    final items = limit == null ? h.items : h.items.take(limit!).toList();
    if (items.isEmpty) {
      return Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
              child: Text(context.l10n.noHistory,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant))));
    }
    return ListView.separated(
      shrinkWrap: embedded,
      physics: embedded ? const NeverScrollableScrollPhysics() : null,
      padding: embedded ? EdgeInsets.zero : const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) => HistoryItemTile(
          item: items[i],
          onTap: () => showCodeDetails(context, items[i]),
          onDelete: () => h.remove(items[i].id)),
    );
  }
}
