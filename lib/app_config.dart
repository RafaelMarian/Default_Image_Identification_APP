import 'package:flutter/material.dart';

/// Single place to customize this template for each identifier app.
/// Change these values when creating Tree Identifier, Coin Identifier, etc.
class AppConfig {
  AppConfig._();

  /// App name shown in launcher and app bar (e.g. "Tree Identifier").
  static const String appName = 'Identifier';

  /// Short label for the thing being identified (e.g. "Tree", "Coin", "Stone").
  /// Used in UI text like "Identify a [identifierType]".
  static const String identifierType = 'Item';

  /// Theme seed color. Change per app for distinct branding.
  static const Color seedColor = Colors.teal;

  /// Bottom navigation bar background color.
  static const Color navBarColor = Color(0xFF1E2329);

  /// Color for nav bar icons and labels (unselected).
  static const Color navBarOnColor = Color(0xFFB0B5BB);
}
