import 'package:flutter/material.dart';
import 'calculator_button.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class ButtonGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context, listen: false);
    final buttons = [
      'C',
      'CE',
      '%',
      '÷',
      '7',
      '8',
      '9',
      '×',
      '4',
      '5',
      '6',
      '-',
      '1',
      '2',
      '3',
      '+',
      '±',
      '0',
      '.',
      '=',
    ];
    return Column(
      children: List.generate(5, (row) {
        return Row(
          children: List.generate(4, (col) {
            final label = buttons[row * 4 + col];
            return CalculatorButton(
              label: label,
              isAccent: ['÷', '×', '-', '+', '='].contains(label),
              onTap: () => calc.onButtonPressed(label),
            );
          }),
        );
      }),
    );
  }
}
