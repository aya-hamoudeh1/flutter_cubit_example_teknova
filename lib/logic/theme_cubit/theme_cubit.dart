import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theme_flow/logic/theme_cubit/theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit() : super(ThemeInitial(ThemeMode.light));

  void toggleTheme() {
    if (state.themeMode == ThemeMode.light) {
      emit(const ThemeChanged(ThemeMode.dark));
    } else {
      emit(const ThemeChanged(ThemeMode.light));
    }
  }

  void setTheme(ThemeMode mode) {
    emit(ThemeChanged(mode));
  }
}
