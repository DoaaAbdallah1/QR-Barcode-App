import 'package:flutter/material.dart';
import '../core/localization/l10n_ext.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

/// Native date picker followed by a native time picker.
Future<DateTime?> pickDateTime(BuildContext context, DateTime? initial) async {
  final now = DateTime.now();
  final date = await showDatePicker(
      context: context,
      initialDate: initial ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10));
  if (date == null || !context.mounted) return null;
  final time = await showTimePicker(
      context: context, initialTime: TimeOfDay.fromDateTime(initial ?? now));
  if (time == null) return null;
  return DateTime(date.year, date.month, date.day, time.hour, time.minute);
}

class DateTimeField extends StatelessWidget {
  const DateTimeField(
      {super.key,
      required this.label,
      required this.value,
      required this.onTap});
  final String label;
  final String? value;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: InputDecorator(
          decoration: InputDecoration(
              labelText: label,
              suffixIcon: const Icon(Iconsax.calendar_copy)),
          child: Text(value ?? context.l10n.tapToPick,
              maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      );
}
