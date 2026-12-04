import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/carvia_theme.dart';
import '../widgets/car_drive_in.dart';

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
    duration: const Duration(milliseconds: 1250),
  )..forward();

  double _sliderProgress = 0.0;

  @override
  void dispose() {
    _introController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleFade = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );
    final subtitleFade = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.12, 0.58, curve: Curves.easeOut),
    );
    final buttonExpand = CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.28, 0.95, curve: Curves.easeOutExpo),
    );

    return Scaffold(
      backgroundColor: CarviaColors.canvas,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Luxury Display Headline
              FadeTransition(
                opacity: titleFade,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.18),
                    end: Offset.zero,
                  ).animate(titleFade),
                  child: const Text(
                    'Drive Your\nDream Car',
                    style: TextStyle(
                      color: CarviaColors.ink,
                      fontSize: 38,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1.3,
                      height: 1.06,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: subtitleFade,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.2),
                    end: Offset.zero,
                  ).animate(subtitleFade),
                  child: const Text(
                    'Rent luxury vehicles effortlessly without\nstress and hassle.',
                    style: TextStyle(
                      color: CarviaColors.muted,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      height: 1.45,
                    ),
                  ),
                ),
              ),

              // Center Transparent Car Cutout driving in cleanly from the right
              Expanded(
                child: Center(
                  child: OverflowBox(
                    maxWidth: MediaQuery.sizeOf(context).width * 1.18,
                    child: SizedBox(
                      width: MediaQuery.sizeOf(context).width * 1.08,
                      child: CarDriveIn(
                        assetPath: 'assets/images/hero_maybach.png',
                        fit: BoxFit.contain,
                        delay: const Duration(milliseconds: 120),
                        duration: const Duration(milliseconds: 1150),
                        slideDistance: 1.15,
                        dragProgress: _sliderProgress,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Bottom Expanding Slide-to-Start Pill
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
  bool _completed = false;

  @override
  void dispose() {
    _chevronController.dispose();
    super.dispose();
  }

  void _complete() {
    if (_completed) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _completed = true;
      _drag = 1.0;
    });
    widget.onProgressChanged(1.0);
    Future<void>.delayed(const Duration(milliseconds: 180), widget.onComplete);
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

          // Fade label & chevrons in smoothly once the pill has expanded past 55%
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
                setState(() => _drag = next);
                widget.onProgressChanged(next);
              },
              onHorizontalDragEnd: (_) {
                if (_completed || widget.expandProgress < 0.9) return;
                if (_drag > 0.55) {
                  _complete();
                } else {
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

                          // Shimmering triple chevrons >>> on the right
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
                                      final alpha =
                                          0.25 +
                                          0.65 *
                                              (phase < 0.5
                                                  ? phase * 2
                                                  : (1 - phase) * 2);
                                      return Padding(
                                        padding: const EdgeInsets.only(left: 1),
                                        child: Icon(
                                          Icons.chevron_right_rounded,
                                          size: 17,
                                          color: Colors.white.withValues(
                                            alpha: alpha,
                                          ),
                                        ),
                                      );
                                    }),
                                  );
                                },
                              ),
                            ),
                          ),

                          // Draggable circular thumb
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
                              decoration: const BoxDecoration(
                                color: CarviaColors.inkAccent,
                                shape: BoxShape.circle,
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
