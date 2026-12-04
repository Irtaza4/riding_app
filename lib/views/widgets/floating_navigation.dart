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

  @override
  Widget build(BuildContext context) {
    const items = <(RentalTab, IconData, IconData)>[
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

    return Center(
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
        decoration: BoxDecoration(
          color: CarviaColors.navPill,
          borderRadius: BorderRadius.circular(30),
          boxShadow: CarviaTheme.navShadow,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: items.map((item) {
            final active = selected == item.$1;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onSelect(item.$1);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: active ? CarviaColors.inkAccent : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedScale(
                    scale: active ? 1.05 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      active ? item.$3 : item.$2,
                      size: 21,
                      color: active ? Colors.white : const Color(0xFF9E9E9E),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
