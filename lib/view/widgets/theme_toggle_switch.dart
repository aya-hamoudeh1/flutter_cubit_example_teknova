import 'package:flutter/material.dart';

class ThemeToggleSwitch extends StatelessWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  const ThemeToggleSwitch({
    super.key,
    required this.themeMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Light"),
        SizedBox(width: 10),
        Switch(
          value: themeMode == ThemeMode.dark,
          onChanged: (isDark) {
            onThemeChanged(isDark ? ThemeMode.dark : ThemeMode.light);
          },
        ),
        SizedBox(width: 10),
        Text("Dark"),
      ],
    );
  }
}
