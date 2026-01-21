import 'package:flutter/material.dart';

class DaySelector extends StatelessWidget {
  final List<int> selectedDays;
  final Function(int) onDaySelected;

  const DaySelector({
    super.key,
    required this.selectedDays,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        final dayIndex = index + 1; // 1 = Monday, 7 = Sunday
        final isSelected = selectedDays.contains(dayIndex);

        return GestureDetector(
          onTap: () => onDaySelected(dayIndex),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? Colors.cyanAccent
                  : Colors.white.withOpacity(0.1),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                          color: Colors.cyanAccent.withOpacity(0.4),
                          blurRadius: 10)
                    ]
                  : [],
            ),
            child: Center(
              child: Text(
                days[index],
                style: TextStyle(
                  color: isSelected ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
