import 'package:flutter/material.dart';
import '../models/calculator_mode.dart';

class ModeSelector extends StatelessWidget {
  final CalculatorMode currentMode;
  final Function(CalculatorMode) onModeChanged;

  const ModeSelector({
    super.key,
    required this.currentMode,
    required this.onModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _modeButton("Basic", CalculatorMode.basic),
          _modeButton("Scientific", CalculatorMode.scientific),
          _modeButton("Programmer", CalculatorMode.programmer),
        ],
      ),
    );
  }

  Widget _modeButton(String label, CalculatorMode mode) {
    final bool isSelected = currentMode == mode;

    return GestureDetector(
      onTap: () => onModeChanged(mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent : Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
