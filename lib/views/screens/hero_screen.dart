import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/carvia_theme.dart';
import '../widgets/car_drive_in.dart';
import '../widgets/masked_text_reveal.dart';

class HeroScreen extends StatefulWidget {
  const HeroScreen({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  State<HeroScreen> createState() => _HeroScreenState();
}

class _HeroScreenState extends State<HeroScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _introController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1350),
  )..forward();

  double _sliderProgress = 0.0;

  @override
  void dispose() {
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final eyebrowReveal = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOutExpo),
    );
    final line1Reveal = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.06, 0.48, curve: Curves.easeOutExpo),
    );
    final line2Reveal = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.14, 0.56, curve: Curves.easeOutExpo),
    );
    final subtitleReveal = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.24, 0.66, curve: Curves.easeOutCubic),
    );
    final watermarkFade = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.15, 0.78, curve: Curves.easeOut),
    );
    final buttonExpand = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.30, 0.96, curve: Curves.easeOutExpo),
    );

    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: CarviaTheme.showroomSpotlight,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Subtle Champagne Gold Collection Eyebrow
                MaskedTextReveal(
                  animation: eyebrowReveal,
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: CarviaColors.champagne,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Flexible(
                        child: Text(
                          'CARVIA · PRIVATE COLLECTION',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: CarviaColors.champagne,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Staggered Masked Editorial Headline Reveal
                MaskedTextReveal(
                  animation: line1Reveal,
                  child: const Text(
                    'Drive Your',
                    style: TextStyle(
                      color: CarviaColors.ink,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.4,
                      height: 1.05,
                    ),
                  ),
                ),
                MaskedTextReveal(
                  animation: line2Reveal,
                  child: const Text(
                    'Dream Car',
                    style: TextStyle(
                      color: CarviaColors.ink,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.4,
                      height: 1.08,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                MaskedTextReveal(
                  animation: subtitleReveal,
                  child: const Text(
                    'Rent luxury vehicles effortlessly without\nstress and hassle.',
                    style: TextStyle(
                      color: CarviaColors.muted,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      height: 1.48,
                    ),
                  ),
                ),

                // Showroom Stage: Ghosted Editorial Watermark + Transparent Car Glide-In
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      // Giant ultra-subtle editorial watermark behind the car
                      Positioned(
                        top: 28,
                        left: -22,
                        right: -22,
                        child: FadeTransition(
                          opacity: watermarkFade,
                          child: Transform.translate(
                            offset: Offset(-_sliderProgress * 18, 0),
                            child: IgnorePointer(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'MAYBACH',
                                  style: TextStyle(
                                    color: CarviaColors.ink.withValues(
                                      alpha: 0.045,
                                    ),
                                    fontSize: 116,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 8,
                                    height: 1.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Transparent Maybach driving in smoothly from the right
                      OverflowBox(
                        maxWidth: screenWidth * 1.18,
                        child: SizedBox(
                          width: screenWidth * 1.08,
                          child: CarDriveIn(
                            assetPath: 'assets/images/hero_maybach.png',
                            fit: BoxFit.contain,
                            delay: const Duration(milliseconds: 120),
                            duration: const Duration(milliseconds: 1180),
                            slideDistance: 1.15,
                            dragProgress: _sliderProgress,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Morphing Slide-to-Unlock Pill with Haptic Drag Ticks
                AnimatedBuilder(
                  animation: buttonExpand,
                  builder: (context, _) {
                    return _SlideToStartPill(
                      label: 'Explore luxury cars',
                      expandProgress: buttonExpand.value,
                      onProgressChanged: (progress) {
                        setState(() => _sliderProgress = progress);
                      },
                      onComplete: widget.onBrowse,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SlideToStartPill extends StatefulWidget {
  const _SlideToStartPill({
    required this.label,
    required this.expandProgress,
    required this.onProgressChanged,
    required this.onComplete,
  });

  final String label;
  final double expandProgress;
  final ValueChanged<double> onProgressChanged;
  final VoidCallback onComplete;

  @override
  State<_SlideToStartPill> createState() => _SlideToStartPillState();
}

class _SlideToStartPillState extends State<_SlideToStartPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _chevronController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  double _drag = 0.0;
  int _lastHapticStep = 0;
  bool _completed = false;

  @override
  void dispose() {
    _chevronController.dispose();
    super.dispose();
  }

  void _complete() {
    if (_completed) return;
    HapticFeedback.heavyImpact();
    setState(() {
      _completed = true;
      _drag = 1.0;
    });
    widget.onProgressChanged(1.0);
    Future<void>.delayed(const Duration(milliseconds: 190), widget.onComplete);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: LayoutBuilder(
        builder: (context, constraints) {
          const inset = 7.0;
          const knobSize = 46.0;
          const minPillWidth = 60.0;
          final fullWidth = constraints.maxWidth;
          final currentWidth =
              lerpDouble(
                minPillWidth,
                fullWidth,
                widget.expandProgress.clamp(0.0, 1.0),
              ) ??
              fullWidth;

          final contentReveal = ((widget.expandProgress - 0.5) / 0.5).clamp(
            0.0,
            1.0,
          );

          final maxDrag = (fullWidth - knobSize - inset * 2).clamp(
            1.0,
            double.infinity,
          );
          final dragPx = _drag * maxDrag;

          return Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: _complete,
              onHorizontalDragUpdate: (details) {
                if (_completed || widget.expandProgress < 0.9) return;
                final next = (_drag + details.delta.dx / maxDrag).clamp(
                  0.0,
                  1.0,
                );
                // Tactile haptic ticks at 25%, 50%, 75% drag milestones
                final step = (next * 4).floor();
                if (step != _lastHapticStep && step > 0 && step < 4) {
                  _lastHapticStep = step;
                  HapticFeedback.selectionClick();
                }
                setState(() => _drag = next);
                widget.onProgressChanged(next);
              },
              onHorizontalDragEnd: (_) {
                if (_completed || widget.expandProgress < 0.9) return;
                if (_drag > 0.55) {
                  _complete();
                } else {
                  _lastHapticStep = 0;
                  setState(() => _drag = 0.0);
                  widget.onProgressChanged(0.0);
                }
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  width: currentWidth,
                  height: 60,
                  decoration: BoxDecoration(
                    color: CarviaColors.ink,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: CarviaColors.hairlineDark,
                      width: 0.5,
                    ),
                    boxShadow: CarviaTheme.navShadow,
                  ),
                  child: OverflowBox(
                    minWidth: fullWidth,
                    maxWidth: fullWidth,
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: fullWidth,
                      height: 60,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Center label fades in after expansion & fades out on drag
                          Opacity(
                            opacity:
                                (contentReveal * (1 - (_drag * 1.45))).clamp(
                                  0.0,
                                  1.0,
                                ),
                            child: Text(
                              widget.label,
                              maxLines: 1,
                              softWrap: false,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                letterSpacing: -0.1,
                              ),
                            ),
                          ),

                          // Shimmering champagne-tinted triple chevrons >>>
                          Positioned(
                            right: 20,
                            child: Opacity(
                              opacity:
                                  (contentReveal * (1 - (_drag * 1.8))).clamp(
                                    0.0,
                                    1.0,
                                  ),
                              child: AnimatedBuilder(
                                animation: _chevronController,
                                builder: (context, _) {
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: List.generate(3, (index) {
                                      final phase =
                                          (_chevronController.value -
                                              index * 0.22) %
                                          1.0;
                                      final intensity = phase < 0.5
                                          ? phase * 2
                                          : (1 - phase) * 2;
                                      final color = Color.lerp(
                                        Colors.white.withValues(alpha: 0.25),
                                        CarviaColors.champagneLight,
                                        intensity,
                                      )!;
                                      return Padding(
                                        padding: const EdgeInsets.only(left: 1),
                                        child: Icon(
                                          Icons.chevron_right_rounded,
                                          size: 17,
                                          color: color,
                                        ),
                                      );
                                    }),
                                  );
                                },
                              ),
                            ),
                          ),

                          // Draggable circular thumb with subtle champagne rim
                          AnimatedPositioned(
                            duration: _completed
                                ? const Duration(milliseconds: 160)
                                : Duration.zero,
                            curve: Curves.easeOutCubic,
                            left: inset + dragPx,
                            top: inset,
                            bottom: inset,
                            child: Container(
                              width: knobSize,
                              height: knobSize,
                              decoration: BoxDecoration(
                                color: CarviaColors.inkAccent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: CarviaColors.champagne.withValues(
                                    alpha: 0.35 + _drag * 0.45,
                                  ),
                                  width: 0.8,
                                ),
                              ),
                              child: const Icon(
                                Icons.chevron_right_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
