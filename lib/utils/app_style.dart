import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyle {
  /* --------------------------- SPACING & RADIUS -------------------------- */

  static const double padding = 16;
  static const double radius = 14;

  static const SizedBox h8 = SizedBox(width: 8);
  static const SizedBox h16 = SizedBox(width: 16);
  static const SizedBox v8 = SizedBox(height: 8);
  static const SizedBox v16 = SizedBox(height: 16);
  static const SizedBox v24 = SizedBox(height: 24);

  /* ------------------------------- TEXT ---------------------------------- */

  static TextStyle title(BuildContext context) {
    return Theme.of(
      context,
    ).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold);
  }

  static TextStyle subtitle(BuildContext context) {
    return Theme.of(
      context,
    ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600);
  }

  static TextStyle body(BuildContext context) {
    return Theme.of(context).textTheme.bodyMedium!;
  }

  static TextStyle caption(BuildContext context) {
    return Theme.of(
      context,
    ).textTheme.bodySmall!.copyWith(fontStyle: FontStyle.italic);
  }

  /* ------------------------------- CARD ---------------------------------- */

  static BoxDecoration card(BuildContext context) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(red: .02, blue: .02, green: .02),
          blurRadius: 1,
          offset: const Offset(0, 1),
        ),
      ],
    );
  }

  static Widget cardWidget({
    required BuildContext context,
    required Widget child,
    EdgeInsets? padding,
  }) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: card(context),
      child: child,
    );
  }

  /* -------------------------------- INPUT -------------------------------- */

  static InputDecoration input(
    BuildContext context, {
    String? hint,
    String? label,
    IconData? icon,

    borderSide = BorderSide.none,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return InputDecoration(
      hintText: hint,
      labelText: label,
      prefixIcon: icon != null ? Icon(icon, color: scheme.primary) : null,
      filled: true,
      fillColor: scheme.surfaceContainerHighest,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: borderSide,
      ),
    );
  }

  /* -------------------------------- BUTTON ------------------------------- */

  static ButtonStyle primaryButton(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 22),
      backgroundColor: scheme.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }

  static ButtonStyle secondaryButton(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 22),
      foregroundColor: scheme.primary,
      side: BorderSide(color: scheme.primary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  /* ----------------------------- APPBAR ------------------------------ */

  static AppBarTheme appBarTheme(Color bg) {
    return AppBarTheme(
      backgroundColor: bg,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 2,
    );
  }

  /* ------------------------------- THEMES ------------------------------- */

  static ThemeData lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      primaryColor: AppColors.lightPrimary,

      scaffoldBackgroundColor: const Color(0xffF7F7F7),

      appBarTheme: appBarTheme(AppColors.lightPrimary),

      colorScheme: ColorScheme.light(
        primary: AppColors.lightPrimary,
        secondary: AppColors.lightSecondary,
        surface: Colors.white,
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.lightPrimary,
        foregroundColor: Colors.white,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightSecondary.withValues(
          red: .08,
          blue: .08,
          green: .08,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      primaryColor: AppColors.darkPrimary,

      scaffoldBackgroundColor: const Color(0xff121212),

      appBarTheme: appBarTheme(AppColors.darkPrimary),

      colorScheme: ColorScheme.dark(
        primary: AppColors.darkPrimary,
        secondary: AppColors.darkSecondary,
        surface: const Color(0xff1E1E1E),
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.darkPrimary,
        foregroundColor: Colors.white,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSecondary.withValues(
          red: .15,
          blue: .15,
          green: .15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /* ---------------------------- TILE COLORS ----------------------------- */
  // Tile colors for light theme
  static const List<Color> tileColorsLight = [
    AppColors.lightPrimary,
    AppColors.lightSecondary,
    Colors.amber,
    Colors.green,
    Colors.purple,
  ];

  // Tile colors for dark theme
  static const List<Color> tileColorsDark = [
    AppColors.darkPrimary,
    AppColors.darkSecondary,
    Colors.amberAccent,
    Colors.greenAccent,
    Colors.purpleAccent,
  ];

  /// Get tile color based on index and theme
  static Color getTileColor(BuildContext context, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final list = isDark ? tileColorsDark : tileColorsLight;
    return list[index % list.length]; // cycles through colors
  }
}
