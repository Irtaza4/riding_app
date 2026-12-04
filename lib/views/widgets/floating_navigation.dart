import 'package:flutter/material.dart';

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
    const items = <(RentalTab, IconData, String)>[
      (RentalTab.cars, Icons.directions_car_filled_outlined, 'Cars'),
      (RentalTab.saved, Icons.favorite_border_rounded, 'Saved'),
      (RentalTab.bookings, Icons.calendar_month_outlined, 'Bookings'),
      (RentalTab.profile, Icons.person_outline_rounded, 'Profile'),
    ];
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF090707),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26090707),
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: items.map((item) {
            final active = selected == item.$1;
            return GestureDetector(
              onTap: () => onSelect(item.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 230),
                curve: Curves.easeOutCubic,
                width: active ? 67 : 49,
                height: 38,
                decoration: BoxDecoration(
                  color: active ? const Color(0xFF35363B) : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item.$2, size: 17, color: Colors.white),
                    if (active) ...[
                      const SizedBox(width: 5),
                      Text(
                        item.$3,
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
