import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/code_details_controller.dart';
import '../controllers/code_details_parser.dart';
import '../controllers/history_controller.dart';
import '../core/localization/l10n_ext.dart';
import '../models/code_item_model.dart';
import 'code_preview.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';


Future<void> showCodeDetails(BuildContext context, CodeItemModel item) =>
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 800),
      builder: (_) => Provider<CodeDetailsController>(
        create: (_) =>
            CodeDetailsController(item, context.read<HistoryController>()),
        child: const _Sheet(),
      ),
    );

class _Sheet extends StatelessWidget {
  const _Sheet();
  @override
  Widget build(BuildContext context) {
    final d = context.read<CodeDetailsController>();
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final messenger = ScaffoldMessenger.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Center(
            child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CodePreview(
                    data: d.item.content,
                    format: d.item.format,
                    boundaryKey: d.previewKey))),
        const SizedBox(height: 16),
        for (final e in d.entries(locale)) _DetailRow(entry: e, onOpen: d.open),
        const SizedBox(height: 12),
        Row(children: [
          _Action(Iconsax.copy_copy, l.copy, () async {
            await d.copy();
            messenger.showSnackBar(SnackBar(content: Text(l.copied)));
          }),
          _Action(Iconsax.export_1_copy, l.share, d.share),
          _Action(Iconsax.import_1_copy , l.save, () async {
            try {
              await d.saveImage();
              messenger.showSnackBar(SnackBar(content: Text(l.saved)));
            } catch (_) {
              messenger.showSnackBar(SnackBar(content: Text(l.errSave)));
            }
          }),
          _Action(Iconsax.trash_copy , l.delete, () async {
            await d.delete();
            if (context.mounted) Navigator.pop(context);
          }, color: cs.error),
        ]),
      ]),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.entry, required this.onOpen});
  final DetailEntry entry;
  final Future<void> Function(Uri) onOpen;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final link = entry.link;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(context.l10n.field(entry.labelKey),
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: cs.onSurfaceVariant)),
        const SizedBox(height: 2),
        link == null
            ? SelectableText(entry.value)
            : InkWell(
                onTap: () => onOpen(link),
                child: Text(entry.value,
                    style: TextStyle(
                        color: cs.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: cs.primary))),
      ]),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action(this.icon, this.label, this.onTap, {this.color});
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final c = color ?? Theme.of(context).colorScheme.primary;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(children: [
              Icon(icon, color: c),
              const SizedBox(height: 4),
              Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall),
            ])),
      ),
    );
  }
}
