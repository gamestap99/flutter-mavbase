import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'settings_event.dart';
part 'settings_state.dart';

/// Settings BLoC - manages app settings like theme
/// 
/// Example of pure BLoC state management without setState
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState()) {
    on<SettingsThemeModeToggled>(_onThemeModeToggled);
    on<SettingsPrimaryColorChanged>(_onPrimaryColorChanged);
    on<SettingsReset>(_onReset);
  }

  /// Toggle between light and dark mode
  void _onThemeModeToggled(
    SettingsThemeModeToggled event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(isDarkMode: !state.isDarkMode));
  }

  /// Change primary color
  void _onPrimaryColorChanged(
    SettingsPrimaryColorChanged event,
    Emitter<SettingsState> emit,
  ) {
    emit(state.copyWith(primaryColor: event.color));
  }

  /// Reset to default settings
  void _onReset(
    SettingsReset event,
    Emitter<SettingsState> emit,
  ) {
    emit(const SettingsState());
  }
}
