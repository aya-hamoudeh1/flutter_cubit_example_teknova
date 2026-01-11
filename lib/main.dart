import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theme_flow/core/theme/app_theme.dart';
import 'package:theme_flow/logic/theme_cubit/theme_cubit.dart';
import 'package:theme_flow/logic/theme_cubit/theme_state.dart';
import 'package:theme_flow/view/selection_theme_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            title: "Theme Flow",
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: state.themeMode,
            home: SelectionThemeScreen(),
          );
        },
      ),
    );
  }
}
