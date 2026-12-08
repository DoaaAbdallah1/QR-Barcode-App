import 'dart:async';

import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../core/localization/l10n_ext.dart';

class PromoBanner extends StatefulWidget {
  const PromoBanner({
    super.key,
    this.onActionTap,
  });

  final VoidCallback? onActionTap;

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  static const int _count = 3;

  final PageController _pageController = PageController();

  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(
      const Duration(seconds: 4),
      (_) {
        if (!_pageController.hasClients) return;

        final nextPage = (_currentPage + 1) % _count;

        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeInOutCubic,
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l = context.l10n;

    final isDark = theme.brightness == Brightness.dark;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final titles = [
      l.promo1,
      l.promo2,
      l.promo3,
    ];

    final actions = [
      l.generate,
      l.scan,
      l.share,
    ];

    final icons = [
      Iconsax.scan_barcode_copy,
      Iconsax.scanner_copy,
      Iconsax.export_1_copy,
    ];

    // Inverted banner colors.
    // Light app theme = dark banner.
    // Dark app theme = light banner.
    final cardColor =
        isDark ? const Color(0xFFF5F5F5) : const Color(0xFF242625);

    final cardEndColor =
        isDark ? const Color(0xFFFFFFFF) : const Color(0xFF303238);

    final foreground =
        isDark ? const Color(0xFF181918) : const Color(0xFFFFFFFF);

    // Keep the original app accent.
    final accent = cs.primary;
    final onAccent = cs.onPrimary;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: 2,
          child: PageView.builder(
            controller: _pageController,
            itemCount: _count,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  final page = _pageController.hasClients &&
                          _pageController.position.haveDimensions
                      ? _pageController.page ?? _currentPage.toDouble()
                      : _currentPage.toDouble();

                  final delta = page - index;

                  final distance = delta.abs().clamp(0.0, 1.0);

                  final direction = isRtl ? -1.0 : 1.0;

                  return Transform.scale(
                    scale: 1 - (distance * 0.045),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: AlignmentDirectional.topStart,
                          end: AlignmentDirectional.bottomEnd,
                          colors: [
                            cardColor,
                            cardEndColor,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(
                          color: foreground.withValues(
                            alpha: 0.08,
                          ),
                        ),
                      
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(26),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: widget.onActionTap,
                            child: Stack(
                              children: [
                                // Decorative circles.
                                PositionedDirectional(
                                  end: -55,
                                  top: -65,
                                  child: _Circle(
                                    size: 185,
                                    color: accent.withValues(
                                      alpha: 0.15,
                                    ),
                                  ),
                                ),
                    
                                PositionedDirectional(
                                  end: 75,
                                  bottom: -75,
                                  child: _Circle(
                                    size: 145,
                                    color: accent.withValues(
                                      alpha: 0.10,
                                    ),
                                  ),
                                ),
                    
                                PositionedDirectional(
                                  start: 22,
                                  bottom: 17,
                                  child: _Circle(
                                    size: 7,
                                    color: accent.withValues(
                                      alpha: 0.65,
                                    ),
                                  ),
                                ),
                    
                                // Main icon.
                                PositionedDirectional(
                                  end: 20,
                                  top: 0,
                                  bottom: 0,
                                  child: Center(
                                    child: Transform.translate(
                                      offset: Offset(
                                        delta * -35 * direction,
                                        0,
                                      ),
                                      child: Container(
                                        width: 78,
                                        height: 78,
                                        decoration: BoxDecoration(
                                          color: accent,
                                          borderRadius:
                                              BorderRadius.circular(24),
                                          boxShadow: [
                                            BoxShadow(
                                              color: accent.withValues(
                                                alpha: 0.30,
                                              ),
                                              blurRadius: 20,
                                              offset: const Offset(
                                                0,
                                                8,
                                              ),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          icons[index],
                                          size: 36,
                                          color: onAccent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                    
                                // Content.
                                Padding(
                                  padding:
                                      const EdgeInsetsDirectional.fromSTEB(
                                    20,
                                    15,
                                    116,
                                    15,
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // App name.
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: accent.withValues(
                                            alpha: 0.16,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 6,
                                              height: 6,
                                              decoration: BoxDecoration(
                                                color: accent,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 7),
                                            Flexible(
                                              child: Text(
                                                l.appName,
                                                maxLines: 1,
                                                overflow:
                                                    TextOverflow.ellipsis,
                                                style: textTheme.labelSmall
                                                    ?.copyWith(
                                                  color: foreground,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                    
                                      const SizedBox(height: 10),
                    
                                      // Promo title.
                                      Text(
                                        titles[index],
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            textTheme.titleMedium?.copyWith(
                                          color: foreground,
                                          fontWeight: FontWeight.w800,
                                          height: 1.3,
                                        ),
                                      ),
                    
                                      const SizedBox(height: 12),
                    
                                      // Action.
                                      Container(
                                        padding: const EdgeInsetsDirectional
                                            .fromSTEB(
                                          13,
                                          7,
                                          8,
                                          7,
                                        ),
                                        decoration: BoxDecoration(
                                          color: accent,
                                          borderRadius:
                                              BorderRadius.circular(30),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                actions[index],
                                                maxLines: 1,
                                                overflow:
                                                    TextOverflow.ellipsis,
                                                style: textTheme.labelMedium
                                                    ?.copyWith(
                                                  color: onAccent,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Container(
                                              width: 22,
                                              height: 22,
                                              decoration: BoxDecoration(
                                                color: onAccent.withValues(
                                                  alpha: 0.18,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                isRtl
                                                    ? Icons.arrow_back_rounded
                                                    : Icons
                                                        .arrow_forward_rounded,
                                                size: 14,
                                                color: onAccent,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        // Page indicators.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _count,
            (index) {
              final isActive = index == _currentPage;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(
                  horizontal: 3,
                ),
                width: isActive ? 25 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: isActive ? accent : cs.outlineVariant,
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
