import 'package:math_expressions/math_expressions.dart';
import 'dart:math';

class ExpressionParser {
  static double evaluate(String input, {bool degree = true}) {
    if (input.trim().isEmpty) return 0.0;
    // Preprocess: replace common tokens
    var expr = input
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('^', '^')
        .replaceAll('π', pi.toString())
        .replaceAll('e', e.toString())
        .replaceAll('√', 'sqrt');

    // handle implicit multiplication like 2π -> 2*pi
    expr = expr.replaceAllMapped(
      RegExp(r'(\d)(π|e|\()'),
      (m) => '${m[1]}*${m[2]}',
    );

    // handle DEG to RAD for trig functions
    if (degree) {
      expr = expr.replaceAllMapped(RegExp(r'(sin|cos|tan|asin|acos|atan)\('), (
        m,
      ) {
        return '${m[1]}(deg2rad(';
      });
      expr =
          'deg2rad(x) = x*pi/180; ' +
          expr; // math_expressions doesn't support custom functions easily, so use wrapper instead
    }

    // Using math_expressions
    Parser p = Parser();
    // Quick mapping: math_expressions doesn't have deg2rad or factorial built-in; implement factorial by function replacement
    expr = expr.replaceAllMapped(RegExp(r'(\d+)!'), (m) {
      final n = int.parse(m[1]!);
      return _factorial(n).toString();
    });

    // math_expressions can't interpret our deg2rad wrapper text; easier approach: convert trig degrees before parsing
    if (degree) {
      expr = _convertTrigDegrees(expr);
    }

    Expression parsed = p.parse(expr);
    ContextModel cm = ContextModel();
    double result = parsed.evaluate(EvaluationType.REAL, cm).toDouble();
    if (result.isInfinite || result.isNaN) throw Exception('Math error');
    return result;
  }

  static String _convertTrigDegrees(String expr) {
    // Find sin( number ) and convert degrees to radians
    // A simple approach: replace sin(x) with sin((x)*pi/180)
    expr = expr.replaceAllMapped(
      RegExp(r'sin\(([^)]+)\)'),
      (m) => 'sin((${m[1]})*pi/180)',
    );
    expr = expr.replaceAllMapped(
      RegExp(r'cos\(([^)]+)\)'),
      (m) => 'cos((${m[1]})*pi/180)',
    );
    expr = expr.replaceAllMapped(
      RegExp(r'tan\(([^)]+)\)'),
      (m) => 'tan((${m[1]})*pi/180)',
    );
    return expr;
  }

  static int _factorial(int n) {
    if (n < 0) throw ArgumentError('Negative factorial');
    int res = 1;
    for (int i = 1; i <= n; i++) res *= i;
    return res;
  }
}
