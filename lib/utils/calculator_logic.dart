import '../models/calculator_settings.dart';
import 'expression_parser.dart';

class CalculatorLogic {
  static String calculate(
      String expression, CalculatorSettings settings) {
    return ExpressionParser.evaluateExpression(expression, settings);
  }
}
