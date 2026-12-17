import 'package:flutter/material.dart';
import 'package:gentrack_week02/theme/app_theme.dart';
import 'screen/home_screen.dart';
import 'screen/about_screen.dart';
import 'screen/help_screen.dart';




void main() {
 runApp(const GenTrackApp());
}

class GenTrackApp extends StatefulWidget {
  const GenTrackApp({super.key});

  @override
  State<GenTrackApp> createState() => _GenTrackAppState();
}

class _GenTrackAppState extends State<GenTrackApp> {
  ThemeMode _themeMode = ThemeMode.light;
  void _toggleTheme() {
  setState(() {
    _themeMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
  });
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GenTrack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      routes: {
  '/about': (context) => const AboutScreen(),
  '/help': (context) => const HelpScreen(),
},
      home: HomeScreen(
  isDark: _themeMode == ThemeMode.dark,
  onToggleTheme: _toggleTheme,
),
    );

}
}