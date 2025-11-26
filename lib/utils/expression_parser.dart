import 'dart:math';
import 'package:math_expressions/math_expressions.dart';
import '../models/calculator_settings.dart';

// 🔥 FIX: define Euler constant
const double euler = 2.71828182845904523536;

class ExpressionParser {
  static String preprocess(String expr, CalculatorSettings settings) {
    String e = expr;

    // UI → Operator
    e = e.replaceAll("×", "*");
    e = e.replaceAll("÷", "/");
    e = e.replaceAll("√", "sqrt");

    // Scientific functions
    e = e.replaceAll("sin", "SIN");
    e = e.replaceAll("cos", "COS");
    e = e.replaceAll("tan", "TAN");
    e = e.replaceAll("ln", "LN");
    e = e.replaceAll("log", "LOG");

    // Constants
    e = e.replaceAll("π", "$pi");
    e = e.replaceAll("e", "$euler");  // 👈 FIXED

    // Programmer ops
    e = e.replaceAll("&", " AND ");
    e = e.replaceAll("|", " OR ");
    e = e.replaceAll("~", " NOT ");
    e = e.replaceAll("<<", " SHL ");
    e = e.replaceAll(">>", " SHR ");

    return e;
  }

  static String evaluateExpression(String raw, CalculatorSettings settings) {
    try {
      String exp = preprocess(raw, settings);

      // Binary & Hex
      if (exp.startsWith("bin(")) {
        final inner = exp.substring(4, exp.length - 1);
        return int.parse(inner).toRadixString(2);
      }
      if (exp.startsWith("hex(")) {
        final inner = exp.substring(4, exp.length - 1);
        return int.parse(inner).toRadixString(16).toUpperCase();
      }

      // DEG/RAD conversion
      exp = exp.replaceAll("SIN", settings.angleMode ? "sin" : "tanToRad.sin");
      exp = exp.replaceAll("COS", settings.angleMode ? "cos" : "tanToRad.cos");
      exp = exp.replaceAll("TAN", settings.angleMode ? "tan" : "tanToRad.tan");

      exp = exp.replaceAll("LN", "ln");
      exp = exp.replaceAll("LOG", "log");

      Parser parser = Parser();
      Expression parsed = parser.parse(exp);
      ContextModel cm = ContextModel();

      double value = parsed.evaluate(EvaluationType.REAL, cm);

      return value.toStringAsFixed(settings.decimalPrecision);
    } catch (e) {
      return "ERR";
    }
  }
}
