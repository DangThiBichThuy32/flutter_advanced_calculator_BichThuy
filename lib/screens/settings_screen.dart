import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculator_provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final calcProvider = Provider.of<CalculatorProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final settings = calcProvider.settings;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Theme", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          DropdownButton<ThemeMode>(
            isExpanded: true,
            value: themeProvider.themeMode,
            items: const [
              DropdownMenuItem(value: ThemeMode.light, child: Text("Light")),
              DropdownMenuItem(value: ThemeMode.dark, child: Text("Dark")),
              DropdownMenuItem(value: ThemeMode.system, child: Text("System Default")),
            ],
            onChanged: (m) {
              if (m != null) {
                themeProvider.setTheme(m);
              }
            },
          ),

          const SizedBox(height: 20),

          const Text("Angle Mode", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          DropdownButton<bool>(
            isExpanded: true,
            value: settings.angleMode,
            items: const [
              DropdownMenuItem(value: true, child: Text("Degrees (DEG)")),
              DropdownMenuItem(value: false, child: Text("Radians (RAD)")),
            ],
            onChanged: (v) {
              if (v != null) {
                calcProvider.setSettings(settings.copyWith(angleMode: v));
              }
            },
          ),

          const SizedBox(height: 20),

          const Text("Decimal Precision", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Slider(
            min: 0,
            max: 10,
            divisions: 10,
            label: settings.decimalPrecision.toString(),
            value: settings.decimalPrecision.toDouble(),
            onChanged: (val) {
              calcProvider.setSettings(
                settings.copyWith(decimalPrecision: val.toInt()),
              );
            },
          ),

          const SizedBox(height: 20),

          SwitchListTile(
            title: const Text("Haptic Feedback"),
            value: settings.hapticFeedback,
            onChanged: (v) => calcProvider.setSettings(settings.copyWith(hapticFeedback: v)),
          ),

          SwitchListTile(
            title: const Text("Sound Effects"),
            value: settings.soundEffects,
            onChanged: (v) => calcProvider.setSettings(settings.copyWith(soundEffects: v)),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              // TODO: Add clear history function
            },
            child: const Text("Clear History"),
          ),
        ],
      ),
    );
  }
}
