import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/generator_controller.dart';
import '../controllers/history_controller.dart';
import '../core/localization/l10n_ext.dart';
import '../models/code_item_model.dart';
import '../widgets/code_preview.dart';
import '../widgets/date_time_field.dart';
import '../widgets/responsive_wrapper.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class GeneratorScreen extends StatelessWidget {
  const GeneratorScreen(
      {super.key, required this.category, required this.format});
  final CodeCategoryEnum category;
  final CodeFormatEnum format;
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (c) =>
            GeneratorController(category, format, c.read<HistoryController>()),
        child: const _View(),
      );
}

TextInputType _keyboard(String key) => switch (key) {
      'fPhone' => TextInputType.phone,
      'fLat' ||
      'fLng' =>
        const TextInputType.numberWithOptions(decimal: true, signed: true),
      'fUrl' || 'fMapLink' => TextInputType.url,
      _ => TextInputType.text,
    };

class _View extends StatelessWidget {
  const _View();
  @override
  Widget build(BuildContext context) {
    final g = context.watch<GeneratorController>();
    final l = context.l10n;
    final cs = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final messenger = ScaffoldMessenger.of(context);
    final isEvent = g.category == CodeCategoryEnum.event;
    final isLocation = g.category == CodeCategoryEnum.location;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.categoryName(g.category)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: Icon(
            Directionality.of(context) == TextDirection.rtl
                ? Iconsax.arrow_right_3_copy
                : Iconsax.arrow_left_2_copy,
          ),
        ),
      ),
      body: SafeArea(
        child: ResponsiveWrapper(
          child: ListView(padding: const EdgeInsets.all(16), children: [
            for (final k in g.category.fieldKeys) ...[
              TextField(
                  controller: g.fields[k],
                  keyboardType: _keyboard(k),
                  decoration: InputDecoration(labelText: l.field(k)),
                  maxLines: g.category == CodeCategoryEnum.text ? 4 : 1),
              const SizedBox(height: 12),
            ],
            if (isLocation) ...[
              Row(children: [
                Expanded(
                    child: OutlinedButton.icon(
                        onPressed: g.pasteMapLink,
                        icon: const Icon(Icons.content_paste_rounded),
                        label: Text(l.paste))),
                const SizedBox(width: 12),
                Expanded(
                    child: OutlinedButton.icon(
                        onPressed: g.openMaps,
                        icon: const Icon(Icons.map_rounded),
                        label: Text(l.openMaps))),
              ]),
              const SizedBox(height: 12),
            ],
            if (isEvent) ...[
              DateTimeField(
                  label: l.fStartDate,
                  value: g.formatDate(g.start, locale),
                  onTap: () async {
                    final d = await pickDateTime(context, g.start);
                    if (d != null) g.setStart(d);
                  }),
              const SizedBox(height: 12),
              DateTimeField(
                  label: l.fEndDate,
                  value: g.formatDate(g.end, locale),
                  onTap: () async {
                    final d = await pickDateTime(context, g.end ?? g.start);
                    if (d != null) g.setEnd(d);
                  }),
              const SizedBox(height: 12),
            ],
            if (g.errorKey != null)
              Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(l.err(g.errorKey!),
                      style: TextStyle(color: cs.error))),
            FilledButton(onPressed: g.generate, child: Text(l.generate)),
            if (g.data != null) ...[
              const SizedBox(height: 24),
              Center(
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CodePreview(
                          data: g.data!,
                          format: g.format,
                          boundaryKey: g.previewKey))),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                    child: OutlinedButton.icon(
                        onPressed: () async {
                          try {
                            await g.saveImage();
                            messenger
                                .showSnackBar(SnackBar(content: Text(l.saved)));
                          } catch (_) {
                            messenger.showSnackBar(
                                SnackBar(content: Text(l.errSave)));
                          }
                        },
                        icon: const Icon(Icons.download_rounded),
                        label: Text(l.save))),
                const SizedBox(width: 12),
                Expanded(
                    child: FilledButton.icon(
                        onPressed: g.share,
                        icon: const Icon(Icons.ios_share_rounded),
                        label: Text(l.share))),
              ]),
            ],
          ]),
        ),
      ),
    );
  }
}
