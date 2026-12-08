import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/localization/l10n_ext.dart';
import '../models/code_item_model.dart';
import 'category_icons.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class HistoryItemTile extends StatelessWidget {
  const HistoryItemTile(
      {super.key,
      required this.item,
      required this.onTap,
      required this.onDelete});
  final CodeItemModel item;
  final VoidCallback onTap, onDelete;
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l = context.l10n;
    final lang = Localizations.localeOf(context).toString();
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 4, 10),
            child: Row(children: [
              CircleAvatar(
                  backgroundColor: cs.primary,
                  child: Icon(iconForCategory(item.category),
                      color: cs.onPrimary, size: 20)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.content.replaceAll('\n', ' '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Wrap(
                          spacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                  border: Border.all(color: cs.outline),
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(
                                  '${l.categoryName(item.category)} · ${item.scanned ? l.scanned : l.generated}',
                                  style:
                                      Theme.of(context).textTheme.labelSmall),
                            ),
                            Text(
                                DateFormat.yMMMd(lang)
                                    .add_jm()
                                    .format(item.createdAt),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(color: cs.onSurfaceVariant)),
                          ]),
                    ]),
              ),
              IconButton(
                  tooltip: l.delete,
                  onPressed: onDelete,
                  icon: const Icon(Iconsax.trash_copy)),
            ]),
          )),
    );
  }
}
