import 'package:flutter/material.dart';
import '../../../core/config/theme_config.dart';

class MoodOptionPicker extends StatelessWidget {
  final int? selectedValue;
  final ValueChanged<int> onSelected;

  const MoodOptionPicker({
    super.key,
    this.selectedValue,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(5, (index) {
        final value = index + 1;
        return _buildMoodOption(value);
      }),
    );
  }

  Widget _buildMoodOption(int value) {
    final isSelected = selectedValue == value;
    final emoji = _getEmoji(value);
    final color = _getColor(value);

    return GestureDetector(
      onTap: () => onSelected(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: isSelected
              ? color.withOpacity(0.2)
              : BrainByteTheme.surfaceLight,
          borderRadius: BorderRadius.circular(BrainByteTheme.radiusMedium),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            emoji,
            style: TextStyle(
              fontSize: isSelected ? 32 : 28,
            ),
          ),
        ),
      ),
    );
  }

  String _getEmoji(int value) {
    switch (value) {
      case 1:
        return '😢';
      case 2:
        return '😔';
      case 3:
        return '😐';
      case 4:
        return '🙂';
      case 5:
        return '😊';
      default:
        return '😐';
    }
  }

  Color _getColor(int value) {
    switch (value) {
      case 1:
        return BrainByteTheme.moodBad;
      case 2:
        return BrainByteTheme.moodLow;
      case 3:
        return BrainByteTheme.moodOkay;
      case 4:
        return BrainByteTheme.moodGood;
      case 5:
        return BrainByteTheme.moodExcellent;
      default:
        return BrainByteTheme.moodOkay;
    }
  }
}
