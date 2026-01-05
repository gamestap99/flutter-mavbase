import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Platform detection utilities
class PlatformUtils {
  PlatformUtils._();

  /// Check if running on web
  static bool get isWeb => kIsWeb;

  /// Check if running on desktop (macOS, Windows, Linux)
  static bool get isDesktop {
    if (kIsWeb) return false;
    return Platform.isMacOS || Platform.isWindows || Platform.isLinux;
  }

  /// Check if running on mobile (iOS, Android)
  static bool get isMobile {
    if (kIsWeb) return false;
    return Platform.isIOS || Platform.isAndroid;
  }

  /// Check if running on iOS
  static bool get isIOS {
    if (kIsWeb) return false;
    return Platform.isIOS;
  }

  /// Check if running on Android
  static bool get isAndroid {
    if (kIsWeb) return false;
    return Platform.isAndroid;
  }

  /// Check if running on macOS
  static bool get isMacOS {
    if (kIsWeb) return false;
    return Platform.isMacOS;
  }

  /// Check if running on Windows
  static bool get isWindows {
    if (kIsWeb) return false;
    return Platform.isWindows;
  }

  /// Check if running on Linux
  static bool get isLinux {
    if (kIsWeb) return false;
    return Platform.isLinux;
  }
}

/// BuildContext extensions
extension ContextExtensions on BuildContext {
  /// Get screen size
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Get screen width
  double get screenWidth => screenSize.width;

  /// Get screen height
  double get screenHeight => screenSize.height;

  /// Check if device is desktop platform (macOS, Windows, Linux)
  bool get isDesktopPlatform => PlatformUtils.isDesktop;

  /// Check if device is mobile platform (iOS, Android)
  bool get isMobilePlatform => PlatformUtils.isMobile;

  /// Check if running on web
  bool get isWeb => PlatformUtils.isWeb;

  /// Check if should use desktop layout
  /// Uses platform check, but also considers screen width for web
  bool get isDesktop {
    if (PlatformUtils.isWeb) {
      // On web, use responsive breakpoint
      return screenWidth >= 600;
    }
    return PlatformUtils.isDesktop;
  }

  /// Check if should use mobile layout
  bool get isMobile => !isDesktop;

  /// Check if screen is tablet size (600-900 width)
  bool get isTablet => screenWidth >= 600 && screenWidth < 900;

  /// Check if screen is large (>= 900 width)
  bool get isLargeScreen => screenWidth >= 900;

  /// Get theme
  ThemeData get theme => Theme.of(this);

  /// Get text theme
  TextTheme get textTheme => theme.textTheme;

  /// Get color scheme
  ColorScheme get colorScheme => theme.colorScheme;

  /// Check if dark mode
  bool get isDarkMode => theme.brightness == Brightness.dark;
}

/// String extensions
extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Check if string is null or empty
  bool get isNullOrEmpty => isEmpty;
}
