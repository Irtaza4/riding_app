import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/carvia_theme.dart';
import '../../viewmodels/car_rental_view_model.dart';

class FloatingNavigation extends StatelessWidget {
  const FloatingNavigation({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final RentalTab selected;
  final ValueChanged<RentalTab> onSelect;

  static const _items = <(RentalTab, IconData, IconData)>[
    (
      RentalTab.cars,
      Icons.directions_car_filled_outlined,
      Icons.directions_car_filled_rounded,
    ),
    (
      RentalTab.saved,
      Icons.favorite_border_rounded,
      Icons.favorite_rounded,
    ),
    (
      RentalTab.bookings,
      Icons.calendar_today_outlined,
      Icons.calendar_today_rounded,
    ),
    (
      RentalTab.profile,
      Icons.person_outline_rounded,
      Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const slotWidth = 54.0;
    const pillSize = 46.0;
    const horizontalPadding = 8.0;
    final activeIndex = _items.indexWhere((e) => e.$1 == selected).clamp(0, 3);
    final totalWidth = horizontalPadding * 2 + slotWidth * _items.length + 2;

    return Center(
      child: Container(
        width: totalWidth,
        height: 62,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(31),
          boxShadow: CarviaTheme.navShadow,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(31),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: horizontalPadding,
              ),
              decoration: BoxDecoration(
                color: CarviaColors.navPill,
                borderRadius: BorderRadius.circular(31),
                border: Border.all(
                  color: CarviaColors.hairlineDark,
                  width: 0.5,
                ),
              ),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  // Liquid sliding active pill indicator with spring glide
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 360),
                    curve: Curves.easeOutBack,
                    left: activeIndex * slotWidth + (slotWidth - pillSize) / 2,
                    top: (62 - pillSize) / 2,
                    child: Container(
                      width: pillSize,
                      height: pillSize,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CarviaColors.inkAccent,
                        border: Border.all(
                          color: CarviaColors.champagne.withValues(alpha: 0.35),
                          width: 0.6,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: CarviaColors.champagne.withValues(
                              alpha: 0.16,
                            ),
                            blurRadius: 12,
                            spreadRadius: 0.5,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 4 Tab Icons
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: _items.map((item) {
                      final active = selected == item.$1;
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onSelect(item.$1);
                        },
                        child: SizedBox(
                          width: slotWidth,
                          height: 62,
                          child: Center(
                            child: AnimatedScale(
                              scale: active ? 1.1 : 1.0,
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOutBack,
                              child: Icon(
                                active ? item.$3 : item.$2,
                                size: 21,
                                color: active
                                    ? Colors.white
                                    : const Color(0xFF9E9E9E),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
