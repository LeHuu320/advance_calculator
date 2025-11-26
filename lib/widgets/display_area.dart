import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';
import '../providers/settings_provider.dart';

class DisplayArea extends StatefulWidget {
  @override
  _DisplayAreaState createState() => _DisplayAreaState();
}

class _DisplayAreaState extends State<DisplayArea> {
  double _localFontSize = 32.0;
  double _startFontSize = 32.0;

  @override
  void initState() {
    super.initState();
    final settings = Provider.of<SettingsProvider>(
      context,
      listen: false,
    ).settings;
    _localFontSize = settings.displayFontSize;
  }

  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context);
    final settingsProv = Provider.of<SettingsProvider>(context, listen: false);
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        // swipe right (dx positive) -> delete last
        if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
          calc.deleteLast();
        }
      },
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity != null && details.primaryVelocity! < 0) {
          // swipe up
          Navigator.of(
            context,
          ).pushNamed('/history'); // or push directly HistoryScreen
        }
      },
      onLongPress: () async {
        // Long press on display -> clear expression
        calc.clearAll();
      },
      onScaleStart: (details) {
        _startFontSize = _localFontSize;
      },
      onScaleUpdate: (details) {
        final newSize = (_startFontSize * details.scale).clamp(16.0, 48.0);
        setState(() => _localFontSize = newSize);
      },
      onScaleEnd: (details) async {
        // lưu font size vào settings
        await settingsProv.setDisplayFontSize(_localFontSize);
      },
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: Theme.of(context).colorScheme.secondary.withOpacity(0.06),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (calc.previousResult != null)
              Text(
                calc.previousResult!,
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).hintColor,
                ),
              ),
            SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              reverse: true,
              child: Text(
                calc.expression,
                style: TextStyle(
                  fontSize: _localFontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (calc.errorMessage != null)
              Text(calc.errorMessage!, style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
