import 'package:material_ui/material_ui.dart';

/// Shared BEARD AI colors and theme (charcoal background, gold accents).
abstract final class AppTheme {
  static const Color background = Color(0xFF111111);
  static const Color surface = Color(0xFF1D1D1D);
  static const Color gold = Color(0xFFD6B27A);

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: gold,
        brightness: Brightness.dark,
      ),
      useMaterial3: true,
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: gold.withValues(alpha: 0.18),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? gold : Colors.white60,
            size: 24,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            color: selected ? gold : Colors.white60,
            fontSize: 9,
            fontWeight: selected ? FontWeight.bold : FontWeight.w500,
            letterSpacing: 0,
          );
        }),
      ),
    );
  }
}
