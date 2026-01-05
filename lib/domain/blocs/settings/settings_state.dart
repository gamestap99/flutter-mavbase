part of 'settings_bloc.dart';

/// Settings state
final class SettingsState extends Equatable {
  final bool isDarkMode;
  final Color primaryColor;

  const SettingsState({
    this.isDarkMode = false,
    this.primaryColor = Colors.deepPurple,
  });

  /// Copy with new values
  SettingsState copyWith({
    bool? isDarkMode,
    Color? primaryColor,
  }) {
    return SettingsState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      primaryColor: primaryColor ?? this.primaryColor,
    );
  }

  /// Get ThemeData based on current settings
  ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: isDarkMode ? Brightness.dark : Brightness.light,
      ),
    );
  }

  @override
  List<Object?> get props => [isDarkMode, primaryColor];
}
