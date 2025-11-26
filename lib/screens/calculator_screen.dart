import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/calculator_provider.dart';
import '../widgets/display_area.dart';
import '../widgets/button_grid.dart';
import '../widgets/mode_selector.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 32, 18, 18),

      appBar: AppBar(
      backgroundColor: const Color(0xFFF2F2F2),
        title: const Text(
          'Advanced Calculator',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          // display
          Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            height: 180,
            width: double.infinity,
            child: DisplayArea(
              expression: provider.expression,
              result: provider.result,
              error: provider.error,
            ),
          ),

          // mode selector
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: const Color(0xFF2A2A2A),
            child: ModeSelector(
              currentMode: provider.mode,
              onModeChanged: (mode) => provider.setMode(mode),
            ),
          ),

          // buttons
          const Expanded(
            child: Padding(
              padding: EdgeInsets.all(10),
              child: ButtonGrid(),
            ),
          ),
        ],
      ),
    );
  }
}