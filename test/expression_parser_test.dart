import 'package:flutter_test/flutter_test.dart';
import '../lib/utils/expression_parser.dart';
import 'dart:math';

void main() {
  test('basic arithmetic', () {
    expect(ExpressionParser.evaluate('2+3*4'), 14);
  });

  test('parentheses and precedence', () {
    expect(ExpressionParser.evaluate('(5+3)*2-4/2'), 14);
  });

  test('trig degrees', () {
    final res = ExpressionParser.evaluate('sin(45)+cos(45)', degree: true);
    expect(res, closeTo(sqrt(2), 1e-3)); // sin45+cos45≈1.4142135
  });

  test('factorial', () {
    expect(ExpressionParser.evaluate('5!'), 120);
  });

  test('memory operations', () {
    // This tests provider-level memory if you build a provider test; or test calculation logic only
  });
}
