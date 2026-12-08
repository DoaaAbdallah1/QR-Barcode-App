import 'package:flutter/material.dart';
import '../core/theme/responsive.dart';

class ResponsiveWrapper extends StatelessWidget {
  const ResponsiveWrapper({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Center(
      child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: Responsive.maxContentWidth),
          child: child));
}
