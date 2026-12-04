import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/carvia_theme.dart';

class FilterOverlay extends StatelessWidget {
  const FilterOverlay({
    super.key,
    required this.visible,
    required this.selectedType,
    required this.selectedTransmission,
    required this.onClose,
    required this.onSelectType,
    required this.onSelectTransmission,
    required this.onReset,
  });

  final bool visible;
  final String selectedType;
  final String selectedTransmission;
  final VoidCallback onClose;
  final ValueChanged<String> onSelectType;
  final ValueChanged<String> onSelectTransmission;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    const types = ['All', 'Supercar', 'Sports', 'Luxury'];
    const transmissions = ['Automatic', 'Manual'];

    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 220),
        child: Stack(
          children: [
            GestureDetector(
              onTap: onClose,
              child: Container(color: CarviaColors.modalScrim),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedSlide(
                offset: visible ? Offset.zero : const Offset(0, 1),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 34),
                  decoration: const BoxDecoration(
                    color: CarviaColors.surface,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: CarviaColors.border,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          const Text(
                            'Filter vehicles',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: CarviaColors.ink,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              HapticFeedback.selectionClick();
                              onReset();
                            },
                            child: const Text(
                              'Reset',
                              style: TextStyle(
                                fontSize: 13,
                                color: CarviaColors.muted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Vehicle type',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: CarviaColors.subtle,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: types.map((type) {
                          final active =
                              (type == 'All' &&
                                  (selectedType == 'Vehicle type' ||
                                      selectedType == 'All')) ||
                              selectedType == type;
                          return _FilterPill(
                            label: type,
                            active: active,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              onSelectType(
                                type == 'All' ? 'Vehicle type' : type,
                              );
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Transmission',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: CarviaColors.subtle,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: transmissions.map((item) {
                          final active = selectedTransmission == item;
                          return _FilterPill(
                            label: item,
                            active: active,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              onSelectTransmission(item);
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? CarviaColors.ink : CarviaColors.studioBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? CarviaColors.ink : CarviaColors.border,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: active ? Colors.white : CarviaColors.ink,
          ),
        ),
      ),
    );
  }
}
