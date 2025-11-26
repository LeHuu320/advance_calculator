import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../providers/calculator_provider.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final calc = Provider.of<CalculatorProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ListTile(
            title: Text('Theme'),
            subtitle: Text('Light / Dark / System'),
            trailing: DropdownButton<ThemeMode>(
              value: theme.mode,
              items: [
                DropdownMenuItem(
                  child: Text('System'),
                  value: ThemeMode.system,
                ),
                DropdownMenuItem(child: Text('Light'), value: ThemeMode.light),
                DropdownMenuItem(child: Text('Dark'), value: ThemeMode.dark),
              ],
              onChanged: (v) => theme.setMode(v!),
            ),
          ),
          SwitchListTile(
            title: Text('Angle mode (Degrees)'),
            value: calc.isDegree,
            onChanged: (v) =>
                calc.isDegree = v, // add setter with notify in provider
          ),
          ListTile(
            title: Text('Decimal precision'),
            subtitle: Text('2 - 10'),
            trailing: DropdownButton<int>(
              value: 4,
              items: List.generate(9, (i) => i + 2)
                  .map((v) => DropdownMenuItem(child: Text('$v'), value: v))
                  .toList(),
              onChanged: (v) {
                /* save to settings */
              },
            ),
          ),
          SwitchListTile(
            title: Text('Haptic feedback'),
            value: true,
            onChanged: (_) {},
          ),
          ListTile(
            title: Text('History size'),
            trailing: DropdownButton<int>(
              value: 50,
              items: [25, 50, 100]
                  .map((e) => DropdownMenuItem(child: Text('$e'), value: e))
                  .toList(),
              onChanged: (v) {
                /* save */
              },
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              // Clear history with confirm
              final ok = await showDialog<bool>(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('Clear all history?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: Text('No'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text('Yes'),
                    ),
                  ],
                ),
              );
              if (ok == true)
                Provider.of<HistoryProvider>(context, listen: false).clear();
            },
            child: Text('Clear All History'),
          ),
        ],
      ),
    );
  }
}
