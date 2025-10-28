import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final SharedPreferences sharedPreferences;

  ThemeBloc({required this.sharedPreferences}) : super(const ThemeState()) {
    on<ToggleThemeEvent>(_onToggleTheme);
    on<SetThemeEvent>(_onSetTheme);
    on<LoadThemeEvent>(_onLoadTheme);
  }

  Future<void> _onToggleTheme(
    ToggleThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    final newThemeMode = state.themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    
    await sharedPreferences.setString('theme_mode', newThemeMode.toString());
    emit(state.copyWith(themeMode: newThemeMode));
  }

  Future<void> _onSetTheme(
    SetThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    await sharedPreferences.setString('theme_mode', event.themeMode.toString());
    emit(state.copyWith(themeMode: event.themeMode));
  }

  Future<void> _onLoadTheme(
    LoadThemeEvent event,
    Emitter<ThemeState> emit,
  ) async {
    final themeModeString = sharedPreferences.getString('theme_mode');
    ThemeMode themeMode = ThemeMode.light;

    if (themeModeString != null) {
      if (themeModeString.contains('dark')) {
        themeMode = ThemeMode.dark;
      } else if (themeModeString.contains('light')) {
        themeMode = ThemeMode.light;
      } else {
        themeMode = ThemeMode.system;
      }
    }

    emit(state.copyWith(themeMode: themeMode));
  }
}
