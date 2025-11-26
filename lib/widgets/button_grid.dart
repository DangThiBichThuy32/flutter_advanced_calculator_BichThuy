import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../models/calculator_mode.dart';
import 'calculator_button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    switch (provider.mode) {
      case CalculatorMode.basic:
        return _buildBasic(provider);
      case CalculatorMode.scientific:
        return _buildScientific(provider);
      case CalculatorMode.programmer:
        return _buildProgrammer(provider);
    }
  }

  // -----------------------------------------------------------
  // BASIC MODE
  // -----------------------------------------------------------
  Widget _buildBasic(CalculatorProvider p) {
    return GridView.count(
      crossAxisCount: 4,
      children: [
        CalculatorButton(label: "C", isAccent: true, onTap: p.clear),
        CalculatorButton(label: "⌫", isAccent: true, onTap: p.deleteLast),
        CalculatorButton(label: "%", isAccent: true, onTap: () => p.input("%")),
        CalculatorButton(label: "÷", isAccent: true, onTap: () => p.input("÷")),

        CalculatorButton(label: "7", onTap: () => p.input("7")),
        CalculatorButton(label: "8", onTap: () => p.input("8")),
        CalculatorButton(label: "9", onTap: () => p.input("9")),
        CalculatorButton(label: "×", isAccent: true, onTap: () => p.input("×")),

        CalculatorButton(label: "4", onTap: () => p.input("4")),
        CalculatorButton(label: "5", onTap: () => p.input("5")),
        CalculatorButton(label: "6", onTap: () => p.input("6")),
        CalculatorButton(label: "-", isAccent: true, onTap: () => p.input("-")),

        CalculatorButton(label: "1", onTap: () => p.input("1")),
        CalculatorButton(label: "2", onTap: () => p.input("2")),
        CalculatorButton(label: "3", onTap: () => p.input("3")),
        CalculatorButton(label: "+", isAccent: true, onTap: () => p.input("+")),

        CalculatorButton(label: "±", onTap: () => p.input("±")),
        CalculatorButton(label: "0", onTap: () => p.input("0")),
        CalculatorButton(label: ".", onTap: () => p.input(".")),
        CalculatorButton(label: "=", isAccent: true, onTap: p.evaluate),
      ],
    );
  }

  // -----------------------------------------------------------
  // SCIENTIFIC MODE
  // -----------------------------------------------------------
  Widget _buildScientific(CalculatorProvider p) {
  return GridView.count(
    crossAxisCount: 6,
    childAspectRatio: 1.1,
    children: [

      // ===== Row 1 =====
      CalculatorButton(label: "2nd", onTap: () {}),
      CalculatorButton(label: "sin", onTap: () => p.input("sin(")),
      CalculatorButton(label: "cos", onTap: () => p.input("cos(")),
      CalculatorButton(label: "tan", onTap: () => p.input("tan(")),
      CalculatorButton(label: "Ln", onTap: () => p.input("ln(")),
      CalculatorButton(label: "log", onTap: () => p.input("log(")),

      // ===== Row 2 =====
      CalculatorButton(label: "x²", onTap: () => p.input("^2")),
      CalculatorButton(label: "√", onTap: () => p.input("sqrt(")),
      CalculatorButton(label: "x^y", onTap: () => p.input("^")),
      CalculatorButton(label: "(", onTap: () => p.input("(")),
      CalculatorButton(label: ")", onTap: () => p.input(")")),
      CalculatorButton(label: "÷", isAccent: true, onTap: () => p.input("÷")),

      // ===== Row 3 =====
      CalculatorButton(label: "MC", onTap: p.memoryClear),
      CalculatorButton(label: "7", onTap: () => p.input("7")),
      CalculatorButton(label: "8", onTap: () => p.input("8")),
      CalculatorButton(label: "9", onTap: () => p.input("9")),
      CalculatorButton(label: "C", isAccent: true, onTap: p.clear),
      CalculatorButton(label: "×", isAccent: true, onTap: () => p.input("×")),

      // ===== Row 4 =====
      CalculatorButton(label: "MR", onTap: p.memoryRecall),
      CalculatorButton(label: "4", onTap: () => p.input("4")),
      CalculatorButton(label: "5", onTap: () => p.input("5")),
      CalculatorButton(label: "6", onTap: () => p.input("6")),
      CalculatorButton(label: "CE", isAccent: true, onTap: p.deleteLast),
      CalculatorButton(label: "-", isAccent: true, onTap: () => p.input("-")),

      // ===== Row 5 =====
      CalculatorButton(label: "M+", onTap: p.memoryAdd),
      CalculatorButton(label: "1", onTap: () => p.input("1")),
      CalculatorButton(label: "2", onTap: () => p.input("2")),
      CalculatorButton(label: "3", onTap: () => p.input("3")),
      CalculatorButton(label: "%", isAccent: true, onTap: () => p.input("%")),
      CalculatorButton(label: "+", isAccent: true, onTap: () => p.input("+")),

      // ===== Row 6 =====
      CalculatorButton(label: "M-", onTap: p.memorySubtract),
      CalculatorButton(label: "±", onTap: () => p.input("±")),
      CalculatorButton(label: "0", onTap: () => p.input("0")),
      CalculatorButton(label: ".", onTap: () => p.input(".")),
      CalculatorButton(label: "π", onTap: () => p.input("3.1415926535")),
      CalculatorButton(label: "=", isAccent: true, onTap: p.evaluate),
    ],
  );
}


  // -----------------------------------------------------------
  // PROGRAMMER MODE
  // -----------------------------------------------------------
  Widget _buildProgrammer(CalculatorProvider p) {
  return Column(
    children: [
      _row([
        _btn("AND", p.input, "&", accent: true),
        _btn("OR", p.input, "|", accent: true),
        _btn("XOR", p.input, "^", accent: true),
        _btn("NOT", p.input, "~", accent: true),
      ]),

      _row([
        _btn("BIN", p.input, "bin("),
        _btn("HEX", p.input, "hex("),
        _btn("<<", p.input, "<<"),
        _btn(">>", p.input, ">>"),
      ]),

      _row([
        _btn("A", p.input, "A"),
        _btn("B", p.input, "B"),
        _btn("C", p.input, "C"),
        _btn("D", p.input, "D"),
      ]),

      _row([
        _btn("E", p.input, "E"),
        _btn("F", p.input, "F"),
        CalculatorButton(label: "C", isAccent: true, onTap: p.clear),
        CalculatorButton(label: "⌫", isAccent: true, onTap: p.deleteLast),
      ]),

      _row([
        _btn("7", p.input, "7"),
        _btn("8", p.input, "8"),
        _btn("9", p.input, "9"),
        _btn("÷", p.input, "÷", accent: true),
      ]),

      _row([
        _btn("4", p.input, "4"),
        _btn("5", p.input, "5"),
        _btn("6", p.input, "6"),
        _btn("×", p.input, "×", accent: true),
      ]),

      _row([
        _btn("1", p.input, "1"),
        _btn("2", p.input, "2"),
        _btn("3", p.input, "3"),
        _btn("-", p.input, "-", accent: true),
      ]),

      _row([
        _btn("0", p.input, "0"),
        _btn(".", p.input, "."),
        CalculatorButton(label: "=", isAccent: true, onTap: p.evaluate),
        _btn("+", p.input, "+", accent: true),
      ]),
    ],
  );
}

Widget _row(List<Widget> children) {
  return Expanded(
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: children.map((w) => Expanded(child: Padding(
        padding: const EdgeInsets.all(4),
        child: w,
      ))).toList(),
    ),
  );
}

Widget _btn(String text, Function(String) cb, String val, {bool accent = false}) {
  return CalculatorButton(
    label: text,
    isAccent: accent,
    onTap: () => cb(val),
  );
}
}