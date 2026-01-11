import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theme_flow/logic/theme_cubit/theme_cubit.dart';
import 'package:theme_flow/logic/theme_cubit/theme_state.dart';
import 'package:theme_flow/view/widgets/theme_toggle_switch.dart';

class SelectionThemeScreen extends StatelessWidget {
  const SelectionThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final isLight = state.themeMode == ThemeMode.light;
        return Scaffold(
          body: Column(
            children: [
              Spacer(),
              Icon(
                isLight ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                size: 140,
                color: isLight ? Colors.orange : Colors.white,
              ),
              SizedBox(height: 40),
              Text(
                "Choose a style",
                style: TextStyle(
                  //color: isLight ? Colors.black : Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),
              Text(
                "uifdsoiufopdfjodsfiuusdffffffffdfdfdddd",

                textAlign: TextAlign.center,
                style: TextStyle(
                  //color: isLight ? Colors.black : Colors.white,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 40),
              ThemeToggleSwitch(
                themeMode: state.themeMode,
                onThemeChanged: (mode) {
                  context.read<ThemeCubit>().setTheme(mode);
                },
              ),
              Spacer(),
            ],
          ),
        );
      },
    );
  }
}
