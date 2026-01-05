part of 'settings_bloc.dart';

/// Settings events
sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

/// Toggle dark mode
final class SettingsThemeModeToggled extends SettingsEvent {
  const SettingsThemeModeToggled();
}

/// Change primary color
final class SettingsPrimaryColorChanged extends SettingsEvent {
  final Color color;

  const SettingsPrimaryColorChanged(this.color);

  @override
  List<Object?> get props => [color];
}

/// Reset to default settings
final class SettingsReset extends SettingsEvent {
  const SettingsReset();
}
