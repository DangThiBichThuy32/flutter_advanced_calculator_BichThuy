import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/calculator_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/history_provider.dart';

import 'screens/calculator_screen.dart';
import 'screens/history_screen.dart';
import 'screens/settings_screen.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = StorageService();

  final themeMode = await storage.loadThemeMode();
  final angleMode = await storage.loadAngleMode();

  runApp(MyApp(
    themeMode: themeMode,
    angleMode: angleMode,
  ));
}

class MyApp extends StatelessWidget {
  final ThemeMode themeMode;
  final bool angleMode;

  const MyApp({
    super.key,
    required this.themeMode,
    required this.angleMode,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HistoryProvider()),

        // attach lịch sử vào calculator provider
        ChangeNotifierProvider(
          create: (context) {
            final calc = CalculatorProvider(angleMode: angleMode);
            calc.attachHistory(
              Provider.of<HistoryProvider>(context, listen: false),
            );
            return calc;
          },
        ),

        ChangeNotifierProvider(create: (_) => ThemeProvider(themeMode)),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            themeMode: theme.themeMode,
            theme: theme.lightTheme,
            darkTheme: theme.darkTheme,
            routes: {
              "/history": (_) => HistoryScreen(),
              "/settings": (_) => SettingsScreen(),
            },
            home: CalculatorScreen(),
          );
        },
      ),
    );
  }
}
