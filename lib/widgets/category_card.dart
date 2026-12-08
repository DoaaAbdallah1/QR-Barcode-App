import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme.labelLarge;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final minSide = constraints.biggest.shortestSide;
            final isCompact = minSide < 95;

            final avatarRadius = (minSide * 0.21).clamp(14.0, 24.0);
            final iconSize = (avatarRadius * 0.95).clamp(15.0, 24.0);
            final spacing = isCompact ? 4.0 : 8.0;
            final padding = isCompact ? 6.0 : 10.0;

            return Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: avatarRadius,
                    backgroundColor: cs.primary,
                    child: Icon(icon, color: cs.onPrimary, size: iconSize),
                  ),
                  SizedBox(height: spacing),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        maxLines: isCompact ? 1 : 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: isCompact
                            ? textStyle?.copyWith(fontSize: 11)
                            : textStyle,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
