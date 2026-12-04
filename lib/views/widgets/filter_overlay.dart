import 'package:flutter/material.dart';

class FilterOverlay extends StatelessWidget {
  const FilterOverlay({
    super.key,
    required this.visible,
    required this.selected,
    required this.onClose,
    required this.onChoose,
  });
  final bool visible;
  final String selected;
  final VoidCallback onClose;
  final ValueChanged<String> onChoose;

  @override
  Widget build(BuildContext context) {
    final options = ['Automatic', 'Manual', 'Sports car', 'Luxury', 'SUV'];
    return IgnorePointer(
      ignoring: !visible,
      child: Stack(
        children: [
          GestureDetector(
            onTap: onClose,
            child: AnimatedOpacity(
              opacity: visible ? .42 : 0,
              duration: const Duration(milliseconds: 220),
              child: const ColoredBox(color: Colors.black),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 360),
            curve: Curves.easeOutCubic,
            left: 10,
            right: 10,
            bottom: visible ? 9 : -390,
            child: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(19, 13, 19, 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F4F2),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x25000000),
                      blurRadius: 24,
                      offset: Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFCEC6C1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Text(
                          'Filters',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: onClose,
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Transmission & vehicle type',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF777777),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: options.map((option) {
                        final active = selected == option;
                        return ChoiceChip(
                          label: Text(option),
                          selected: active,
                          onSelected: (_) => onChoose(option),
                          selectedColor: const Color(0xFF090707),
                          backgroundColor: Colors.white,
                          labelStyle: TextStyle(
                            color: active
                                ? Colors.white
                                : const Color(0xFF090707),
                            fontSize: 11,
                          ),
                          side: BorderSide.none,
                          showCheckmark: false,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 11),
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: FilledButton(
                        onPressed: onClose,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF090707),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Show cars'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
