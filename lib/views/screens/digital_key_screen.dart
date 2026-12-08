import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/rental_car.dart';
import '../../theme/carvia_theme.dart';
import '../widgets/car_drive_in.dart';
import '../widgets/frosted_surface.dart';

class DigitalKeyScreen extends StatefulWidget {
  const DigitalKeyScreen({
    super.key,
    required this.car,
    required this.onClose,
  });

  final RentalCar car;
  final VoidCallback onClose;

  @override
  State<DigitalKeyScreen> createState() => _DigitalKeyScreenState();
}

class _DigitalKeyScreenState extends State<DigitalKeyScreen>
    with TickerProviderStateMixin {
  late final AnimationController _shimmerController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  )..repeat();

  late final AnimationController _pulseController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat(reverse: true);

  Timer? _countdownTimer;
  Duration _remaining = const Duration(hours: 2, minutes: 14, seconds: 38);

  bool _unlocked = false;
  bool _climateOn = false;
  bool _lightsFlashing = false;
  bool _hornActive = false;
  String _statusMessage = 'Vehicle secured · Proximity key ready';

  @override
  void initState() {
    super.initState();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() {
        if (_remaining.inSeconds > 0) {
          _remaining -= const Duration(seconds: 1);
        }
      });
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _shimmerController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  String _formatCountdown(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}h : ${two(d.inMinutes.remainder(60))}m : ${two(d.inSeconds.remainder(60))}s';
  }

  void _toggleLock() {
    HapticFeedback.heavyImpact();
    setState(() {
      _unlocked = !_unlocked;
      _statusMessage = _unlocked
          ? 'Doors unlocked · Welcome inside'
          : 'Vehicle locked · Alarm armed';
    });
  }

  void _toggleClimate() {
    HapticFeedback.mediumImpact();
    setState(() {
      _climateOn = !_climateOn;
      _statusMessage = _climateOn
          ? 'Cabin pre-conditioning set to 21°C'
          : 'Climate control turned off';
    });
  }

  void _flashLights() {
    HapticFeedback.lightImpact();
    setState(() {
      _lightsFlashing = true;
      _statusMessage = 'Headlights flashed to locate vehicle';
    });
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _lightsFlashing = false);
    });
  }

  void _honkHorn() {
    HapticFeedback.heavyImpact();
    setState(() {
      _hornActive = true;
      _statusMessage = 'Acoustic horn signal sent';
    });
    Future<void>.delayed(const Duration(milliseconds: 220), () {
      HapticFeedback.mediumImpact();
    });
    Future<void>.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _hornActive = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: CarviaColors.obsidian,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Bar
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        widget.onClose();
                      },
                      child: const FrostedGlass(
                        width: 42,
                        height: 42,
                        borderRadius: BorderRadius.all(Radius.circular(21)),
                        blurSigma: 12,
                        color: Color(0x26FFFFFF),
                        borderColor: CarviaColors.hairlineDark,
                        child: Center(
                          child: Icon(
                            Icons.chevron_left_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        children: [
                          const Text(
                            'CARVIA DIGITAL KEY',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: CarviaColors.champagne,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.6,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            car.licensePlate,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x1F34D399),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0x5534D399),
                          width: 0.6,
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 7,
                            color: Color(0xFF34D399),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'ACTIVE',
                            style: TextStyle(
                              color: Color(0xFF34D399),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Metallic Obsidian Digital Keycard with Animated Champagne Shimmer Border
                Expanded(
                  child: AnimatedBuilder(
                    animation: _shimmerController,
                    builder: (context, child) {
                      final angle = _shimmerController.value * 2 * math.pi;
                      return Container(
                        padding: const EdgeInsets.all(1.2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: SweepGradient(
                            transform: GradientRotation(angle),
                            colors: [
                              CarviaColors.champagne.withValues(alpha: 0.12),
                              CarviaColors.champagneLight.withValues(
                                alpha: 0.75,
                              ),
                              CarviaColors.champagne.withValues(alpha: 0.12),
                              Colors.white.withValues(alpha: 0.08),
                              CarviaColors.champagne.withValues(alpha: 0.12),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: CarviaColors.champagne.withValues(
                                alpha: _lightsFlashing ? 0.30 : 0.10,
                              ),
                              blurRadius: _lightsFlashing ? 38 : 26,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: child,
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(29),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1A1A20),
                            Color(0xFF101014),
                            Color(0xFF161519),
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      car.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 21,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: -0.4,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    const Text(
                                      'Pickup · Nov 28, 10:00 AM',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Icon(
                                Icons.nfc_rounded,
                                color: CarviaColors.champagne.withValues(
                                  alpha: 0.75,
                                ),
                                size: 22,
                              ),
                            ],
                          ),

                          // Car Stage inside Keycard
                          Expanded(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Ghosted Watermark
                                Positioned(
                                  top: 16,
                                  left: 0,
                                  right: 0,
                                  child: IgnorePointer(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        car.watermark,
                                        style: TextStyle(
                                          color: Colors.white.withValues(
                                            alpha: 0.045,
                                          ),
                                          fontSize: 72,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 7,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                // Headlights / Spotlight Glow
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 280),
                                  width: 220,
                                  height: 110,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: CarviaColors.champagne
                                            .withValues(
                                              alpha: _lightsFlashing
                                                  ? 0.42
                                                  : 0.14,
                                            ),
                                        blurRadius: _lightsFlashing ? 64 : 46,
                                        spreadRadius: _lightsFlashing ? 16 : 4,
                                      ),
                                    ],
                                  ),
                                ),

                                // Reserved Car Cutout driving in
                                CarDriveIn(
                                  assetPath: car.imageAsset,
                                  fit: BoxFit.contain,
                                  showGroundShadow: false,
                                  duration: const Duration(milliseconds: 950),
                                  slideDistance: 0.7,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Pickup Countdown Row
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.04),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: CarviaColors.hairlineDark,
                                width: 0.5,
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.schedule_rounded,
                                  size: 16,
                                  color: CarviaColors.champagneLight,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'PICKUP IN',
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _formatCountdown(_remaining),
                                    textAlign: TextAlign.right,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      fontFeatures: [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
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

                const SizedBox(height: 18),

                // Live Telemetry / Status Pill
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: Text(
                    _statusMessage,
                    key: ValueKey(_statusMessage),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // 4 Interactive Remote Controls with Pulsing Glow Rings
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _KeyControlButton(
                      icon: _unlocked
                          ? Icons.lock_open_rounded
                          : Icons.lock_outline_rounded,
                      label: _unlocked ? 'Unlock' : 'Locked',
                      active: _unlocked,
                      pulseAnimation: _pulseController,
                      activeColor: const Color(0xFF34D399),
                      onTap: _toggleLock,
                    ),
                    _KeyControlButton(
                      icon: Icons.ac_unit_rounded,
                      label: _climateOn ? '21°C On' : 'Climate',
                      active: _climateOn,
                      pulseAnimation: _pulseController,
                      activeColor: CarviaColors.champagneLight,
                      onTap: _toggleClimate,
                    ),
                    _KeyControlButton(
                      icon: Icons.highlight_rounded,
                      label: 'Lights',
                      active: _lightsFlashing,
                      pulseAnimation: _pulseController,
                      activeColor: CarviaColors.champagneLight,
                      onTap: _flashLights,
                    ),
                    _KeyControlButton(
                      icon: Icons.campaign_outlined,
                      label: 'Horn',
                      active: _hornActive,
                      pulseAnimation: _pulseController,
                      activeColor: CarviaColors.champagneLight,
                      onTap: _honkHorn,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _KeyControlButton extends StatelessWidget {
  const _KeyControlButton({
    required this.icon,
    required this.label,
    required this.active,
    required this.pulseAnimation,
    required this.activeColor,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final Animation<double> pulseAnimation;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedBuilder(
            animation: pulseAnimation,
            builder: (context, child) {
              final pulse = active ? pulseAnimation.value : 0.0;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: active
                      ? activeColor.withValues(alpha: 0.16)
                      : CarviaColors.obsidianCard,
                  border: Border.all(
                    color: active
                        ? activeColor.withValues(alpha: 0.75)
                        : CarviaColors.hairlineDark,
                    width: active ? 1.2 : 0.6,
                  ),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: activeColor.withValues(
                              alpha: 0.18 + 0.18 * pulse,
                            ),
                            blurRadius: 16 + 8 * pulse,
                            spreadRadius: 1 + 2 * pulse,
                          ),
                        ]
                      : null,
                ),
                child: child,
              );
            },
            child: Icon(
              icon,
              size: 24,
              color: active ? activeColor : Colors.white70,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : Colors.white54,
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
