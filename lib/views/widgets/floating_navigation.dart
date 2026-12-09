import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../../viewmodels/car_rental_view_model.dart';

class FloatingNavigation extends StatelessWidget {
  const FloatingNavigation({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  final RentalTab selected;
  final ValueChanged<RentalTab> onSelect;

  static const _tabsOrder = <RentalTab>[
    RentalTab.cars,
    RentalTab.saved,
    RentalTab.bookings,
    RentalTab.profile,
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _tabsOrder.indexOf(selected).clamp(0, 3);

    return GlassTabBar.bottom(
      selectedIndex: selectedIndex,
      onTabSelected: (index) {
        HapticFeedback.selectionClick();
        onSelect(_tabsOrder[index]);
      },
      tabs: const [
        GlassTab(
          icon: Icon(CupertinoIcons.car_detailed),
          label: 'Cars',
        ),
        GlassTab(
          icon: Icon(CupertinoIcons.heart),
          activeIcon: Icon(CupertinoIcons.heart_fill),
          label: 'Saved',
        ),
        GlassTab(
          icon: Icon(CupertinoIcons.calendar),
          label: 'Bookings',
        ),
        GlassTab(
          icon: Icon(CupertinoIcons.person),
          activeIcon: Icon(CupertinoIcons.person_fill),
          label: 'Profile',
        ),
      ],
    );
  }
}
