import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_theme.dart';
import 'semantic_colors.dart';

abstract final class AppTheme {
  static final ThemeData light = _build(_Tokens.light);
  static final ThemeData dark = _build(_Tokens.dark);

  static ColorScheme _colorScheme(_Tokens t) => ColorScheme(
    brightness: t.brightness,
    // Used across the app for text and icons, so dark mode needs the light link blue here; filled buttons take buttonPrimary below.
    primary: t.textLink,
    onPrimary: t.onPrimary,
    primaryContainer: t.surfaceSelected,
    onPrimaryContainer: t.textOnLightBlue,
    secondary: t.textSecondary,
    onSecondary: t.onPrimary,
    secondaryContainer: t.surfaceSecondary,
    onSecondaryContainer: t.textPrimary,
    tertiary: t.textAccent,
    onTertiary: t.onPrimary,
    tertiaryContainer: t.infoContainer,
    onTertiaryContainer: t.onInfoContainer,
    error: t.error,
    onError: t.onPrimary,
    errorContainer: t.errorContainer,
    onErrorContainer: t.onErrorContainer,
    surface: t.surfacePrimary,
    onSurface: t.textPrimary,
    surfaceContainerHighest: t.surfaceSecondary,
    onSurfaceVariant: t.textSecondary,
    outline: t.borderDefault,
    outlineVariant: t.divider,
    inverseSurface: t.surfaceDark,
    onInverseSurface: t.textInverse,
    inversePrimary: t.textAccent,
    scrim: t.surfaceOverlay,
  );

  static ThemeData _build(_Tokens t) {
    final textTheme = AppTextTheme.build(t.textPrimary);

    return ThemeData(
      useMaterial3: true,
      colorScheme: _colorScheme(t),
      scaffoldBackgroundColor: t.bgBase,
      textTheme: textTheme,
      extensions: [t.semantic],
      dividerColor: t.divider,
      appBarTheme: AppBarTheme(
        backgroundColor: t.bgBase,
        foregroundColor: t.textPrimary,
        // Pinned off: M3 defaults tint the bar with ColorScheme.primary once content scrolls under it, which read as a color change.
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        elevation: 2,
        scrolledUnderElevation: 2,
        titleTextStyle: textTheme.titleLarge,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: t.surfacePrimary,
        surfaceTintColor: Colors.transparent,
        // No pill behind the selected icon — color alone signals the active tab.
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected) ? t.textLink : t.textTertiary,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelSmall?.copyWith(
            color: states.contains(WidgetState.selected) ? t.textLink : t.textTertiary,
            fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: t.buttonPrimary,
        foregroundColor: t.textInverse,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      cardTheme: CardThemeData(
        color: t.surfacePrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: t.divider),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: t.buttonPrimary,
          foregroundColor: t.textInverse,
          disabledBackgroundColor: t.buttonDisabled,
          disabledForegroundColor: t.textDisabled,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.pressed) ? t.buttonPrimaryPressed : null,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: t.buttonSecondary,
          foregroundColor: t.textPrimary,
          disabledBackgroundColor: t.buttonDisabled,
          disabledForegroundColor: t.textDisabled,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.pressed) ? t.buttonSecondaryPressed : null,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: t.textLink,
          disabledForegroundColor: t.textDisabled,
          side: BorderSide(color: t.borderDefault),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: t.textLink,
          disabledForegroundColor: t.textDisabled,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: t.surfaceSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: t.borderFocused, width: 1.5),
        ),
        // Explicit because TextField and DropdownButtonFormField resolve a missing errorBorder differently, which made the same errorText render a red outline on one and nothing on the other.
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: t.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: t.error, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: t.surfaceDark,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: t.textInverse),
        actionTextColor: t.textAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

/// The colours the theme is built from, one set per brightness.
class _Tokens {
  const _Tokens({
    required this.brightness,
    required this.semantic,
    required this.onPrimary,
    required this.bgBase,
    required this.surfacePrimary,
    required this.surfaceSecondary,
    required this.surfaceSelected,
    required this.surfaceDark,
    required this.surfaceOverlay,
    required this.divider,
    required this.borderDefault,
    required this.borderFocused,
    required this.buttonPrimary,
    required this.buttonPrimaryPressed,
    required this.buttonSecondary,
    required this.buttonSecondaryPressed,
    required this.buttonDisabled,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textLink,
    required this.textAccent,
    required this.textInverse,
    required this.textOnLightBlue,
    required this.error,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.infoContainer,
    required this.onInfoContainer,
  });

  final Brightness brightness;
  final SemanticColors semantic;
  final Color onPrimary;
  final Color bgBase;
  final Color surfacePrimary;
  final Color surfaceSecondary;
  final Color surfaceSelected;
  final Color surfaceDark;
  final Color surfaceOverlay;
  final Color divider;
  final Color borderDefault;
  final Color borderFocused;
  final Color buttonPrimary;
  final Color buttonPrimaryPressed;
  final Color buttonSecondary;
  final Color buttonSecondaryPressed;
  final Color buttonDisabled;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textLink;
  final Color textAccent;
  final Color textInverse;
  final Color textOnLightBlue;
  final Color error;
  final Color errorContainer;
  final Color onErrorContainer;
  final Color infoContainer;
  final Color onInfoContainer;

  static const light = _Tokens(
    brightness: Brightness.light,
    semantic: SemanticColors.light,
    onPrimary: AppColors.textInverse,
    bgBase: AppColors.bgBase,
    surfacePrimary: AppColors.surfacePrimary,
    surfaceSecondary: AppColors.surfaceSecondary,
    surfaceSelected: AppColors.surfaceSelected,
    surfaceDark: AppColors.surfaceDark,
    surfaceOverlay: AppColors.surfaceOverlay,
    divider: AppColors.divider,
    borderDefault: AppColors.borderDefault,
    borderFocused: AppColors.borderFocused,
    buttonPrimary: AppColors.buttonPrimary,
    buttonPrimaryPressed: AppColors.buttonPrimaryPressed,
    buttonSecondary: AppColors.buttonSecondary,
    buttonSecondaryPressed: AppColors.buttonSecondaryPressed,
    buttonDisabled: AppColors.buttonDisabled,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textTertiary: AppColors.textTertiary,
    textDisabled: AppColors.textDisabled,
    textLink: AppColors.textLink,
    textAccent: AppColors.textAccent,
    textInverse: AppColors.textInverse,
    textOnLightBlue: AppColors.textOnLightBlue,
    error: AppColors.error,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    infoContainer: AppColors.infoContainer,
    onInfoContainer: AppColors.onInfoContainer,
  );

  static const dark = _Tokens(
    brightness: Brightness.dark,
    semantic: SemanticColors.dark,
    onPrimary: AppColorsDark.bgBase,
    bgBase: AppColorsDark.bgBase,
    surfacePrimary: AppColorsDark.surfacePrimary,
    surfaceSecondary: AppColorsDark.surfaceSecondary,
    surfaceSelected: AppColorsDark.surfaceSelected,
    surfaceDark: AppColorsDark.surfaceDark,
    surfaceOverlay: AppColorsDark.surfaceOverlay,
    divider: AppColorsDark.divider,
    borderDefault: AppColorsDark.borderDefault,
    borderFocused: AppColorsDark.borderFocused,
    buttonPrimary: AppColorsDark.buttonPrimary,
    buttonPrimaryPressed: AppColorsDark.buttonPrimaryPressed,
    buttonSecondary: AppColorsDark.buttonSecondary,
    buttonSecondaryPressed: AppColorsDark.buttonSecondaryPressed,
    buttonDisabled: AppColorsDark.buttonDisabled,
    textPrimary: AppColorsDark.textPrimary,
    textSecondary: AppColorsDark.textSecondary,
    textTertiary: AppColorsDark.textTertiary,
    textDisabled: AppColorsDark.textDisabled,
    textLink: AppColorsDark.textLink,
    textAccent: AppColorsDark.textAccent,
    textInverse: AppColorsDark.textInverse,
    textOnLightBlue: AppColorsDark.textOnLightBlue,
    error: AppColorsDark.error,
    errorContainer: AppColorsDark.errorContainer,
    onErrorContainer: AppColorsDark.onErrorContainer,
    infoContainer: AppColorsDark.infoContainer,
    onInfoContainer: AppColorsDark.onInfoContainer,
  );
}

/// Destructive/ghost button styles — no dedicated Material widget for these.
abstract final class AppButtonStyles {
  static final destructive = ElevatedButton.styleFrom(
    backgroundColor: AppColors.buttonDestructive,
    foregroundColor: AppColors.textInverse,
    disabledBackgroundColor: AppColors.buttonDisabled,
    disabledForegroundColor: AppColors.textDisabled,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  );

  // Every caller sets its own foreground, so no brightness-specific colour here.
  static final ghost = TextButton.styleFrom(
    foregroundColor: AppColors.buttonPrimary,
    disabledForegroundColor: AppColors.textDisabled,
  );
}
