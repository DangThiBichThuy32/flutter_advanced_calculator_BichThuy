import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String label;
  final bool isAccent;
  final VoidCallback? onTap;

  const CalculatorButton({
    super.key,
    required this.label,
    this.isAccent = false,
    this.onTap,
  });

  // ----------------------------------------------------------
  // PHÂN LOẠI MÀU NÚT — ĐÃ CHỈNH MÀU ĐẸP
  // ----------------------------------------------------------
  Color _resolveColor() {
    const digits = ["0","1","2","3","4","5","6","7","8","9"];
    const operators = ["+", "-", "×", "÷", "%"];
    const deleteKeys = ["C", "CE", "⌫"];
    const science = ["sin","cos","tan","ln","log","(",")","x²","^","√","π","e"];
    const programmer = ["BIN","HEX","<<",">>","AND","OR","XOR","NOT",
      "A","B","C","D","E","F"];

    if (digits.contains(label)) return const Color(0xFF3B3B3B);        // xám đậm
    if (operators.contains(label)) return const Color(0xFF4C8CFF);     // xanh lam
    if (deleteKeys.contains(label)) return const Color(0xFFFF6B6B);    // đỏ coral
    if (label == "=") return const Color(0xFF34C759);                  // xanh neon
    if (science.contains(label)) return const Color(0xFF5A5A5A);       // xám mid
    if (programmer.contains(label)) return const Color(0xFF6E6E6E);    // xám nhạt

    return const Color(0xFF3C3C3C); // fallback
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isAccent ? const Color(0xFF4C8CFF) : _resolveColor();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(6),

        constraints: const BoxConstraints(
          minHeight: 62,
          minWidth: 62,
        ),

        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),

        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              fontFamilyFallback: [
                'Roboto',
                'Arial',
                'Noto Sans',
                'Noto Sans Symbols',
                'sans-serif',
              ],
            ),
          ),
        ),
      ),
    );
  }
}
