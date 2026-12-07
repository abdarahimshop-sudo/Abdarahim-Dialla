import 'package:flutter/material.dart';

class AppTheme {
  static const orange = Color(0xFFFF9F1C);
  static const blue = Color(0xFF4CC9F0);
  static const bg = Color(0xFF101318);
  static const surface = Color(0xFF1A1F27);
  static const surfaceHigh = Color(0xFF232A35);

  static ThemeData dark() {
    final scheme = ColorScheme.dark(
      primary: orange,
      onPrimary: Colors.black,
      secondary: blue,
      onSecondary: Colors.black,
      surface: surface,
      onSurface: Colors.white,
      error: Colors.redAccent,
      onError: Colors.white,
    );
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      fontFamily: null,
    );
    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
        prefixIconColor: orange,
      ),
      chipTheme: base.chipTheme.copyWith(
        selectedColor: orange.withOpacity(0.25),
        backgroundColor: surfaceHigh,
        labelStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.white.withOpacity(0.08)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: orange.withOpacity(0.25),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? const IconThemeData(color: orange)
              : const IconThemeData(color: Colors.white70),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            color: states.contains(WidgetState.selected)
                ? orange
                : Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      dividerColor: Colors.white.withOpacity(0.08),
      listTileTheme: const ListTileThemeData(iconColor: orange),
    );
  }
}
