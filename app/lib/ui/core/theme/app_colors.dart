import 'package:flutter/material.dart';

/// Design tokens from Figma (jgNXK7udS3SrZJkqjcmwss, node 1:191) — source of truth for app_theme.dart's ColorScheme.
abstract final class AppColors {
  // Backgrounds / surfaces
  static const bgBase = Color(0xFFF4F7FC);
  static const surfacePrimary = Color(0xFFFFFFFF);
  static const surfaceSecondary = Color(0xFFE8EFF8);
  static const surfaceSelected = Color(0xFFD8E5F7);
  static const surfaceElevated = Color(0xFFFFFFFF);
  static const surfaceDark = Color(0xFF061F4A);
  static const surfaceOverlay = Color(0x8F061F4A); // rgba(6,31,74,0.56)
  static const divider = Color(0xFFDCE4EF);
  static const borderDefault = Color(0xFFCCD8E8);
  static const borderFocused = Color(0xFF1479D1);

  // Buttons
  static const buttonPrimary = Color(0xFF0B3D91);
  static const buttonPrimaryPressed = Color(0xFF082E6D);
  static const buttonSecondary = Color(0xFFD8E5F7);
  static const buttonSecondaryPressed = Color(0xFFC3D7F1);
  static const buttonDestructive = Color(0xFFBA3344);
  static const buttonDisabled = Color(0xFFD9E1EC);

  // Text
  static const textPrimary = Color(0xFF0C1F3F);
  static const textSecondary = Color(0xFF536985);
  static const textTertiary = Color(0xFF657991);
  static const textDisabled = Color(0xFF8292A8);
  static const textLink = Color(0xFF0B3D91);
  static const textAccent = Color(0xFF1479D1);
  static const textInverse = Color(0xFFFFFFFF);
  static const textOnLightBlue = Color(0xFF082E6D);
  static const textDestructive = Color(0xFFBA3344);

  // Semantic — success
  static const success = Color(0xFF1F7A63);
  static const successContainer = Color(0xFFDDF2EA);
  static const onSuccessContainer = Color(0xFF155342);

  // Semantic — warning
  static const warning = Color(0xFFB8660F);
  static const warningContainer = Color(0xFFFFF0DB);
  static const onWarningContainer = Color(0xFF6A3600);

  // Semantic — error
  static const error = Color(0xFFBA3344);
  static const errorContainer = Color(0xFFFBE4E7);
  static const onErrorContainer = Color(0xFF76202B);

  // Semantic — info
  static const info = Color(0xFF1479D1);
  static const infoContainer = Color(0xFFD9EDFC);
  static const onInfoContainer = Color(0xFF084B84);

  // Semantic — neutral
  static const neutral = Color(0xFF536985);
  static const neutralContainer = Color(0xFFE8EFF8);
  static const onNeutralContainer = Color(0xFF334B68);
}

/// Dark counterparts of [AppColors], same names; from the approved dive log mockups (docs/divelog-mockups).
abstract final class AppColorsDark {
  static const bgBase = Color(0xFF07142B);
  static const surfacePrimary = Color(0xFF11233F);
  static const surfaceSecondary = Color(0xFF1A2E4F);
  static const surfaceSelected = Color(0xFF1D3559);
  static const surfaceElevated = Color(0xFF162B4C);
  static const surfaceDark = Color(0xFF12346F);
  static const surfaceOverlay = Color(0xA3020814);
  static const divider = Color(0xFF263B5C);
  static const borderDefault = Color(0xFF314A70);
  static const borderFocused = Color(0xFF5AA9F0);
  static const buttonPrimary = Color(0xFF2F6FD6);
  static const buttonPrimaryPressed = Color(0xFF2459B0);
  static const buttonSecondary = Color(0xFF1D3559);
  static const buttonSecondaryPressed = Color(0xFF28477A);
  static const buttonDestructive = Color(0xFFC9404F);
  static const buttonDisabled = Color(0xFF1C2C47);
  static const textPrimary = Color(0xFFE8EFF9);
  static const textSecondary = Color(0xFFA5B6CE);
  static const textTertiary = Color(0xFF8FA2BD);
  static const textDisabled = Color(0xFF6B7F9C);
  static const textLink = Color(0xFF8FBEF7);
  static const textAccent = Color(0xFF5AA9F0);
  static const textInverse = Color(0xFFFFFFFF);
  static const textOnLightBlue = Color(0xFFCFE0F7);
  static const textDestructive = Color(0xFFFF8A93);
  static const success = Color(0xFF5CC2A4);
  static const successContainer = Color(0xFF143D36);
  static const onSuccessContainer = Color(0xFFA9E5D3);
  static const warning = Color(0xFFF0A85C);
  static const warningContainer = Color(0xFF452E12);
  static const onWarningContainer = Color(0xFFFFD9A8);
  static const error = Color(0xFFFF8A93);
  static const errorContainer = Color(0xFF4A1E28);
  static const onErrorContainer = Color(0xFFFFC9CE);
  static const info = Color(0xFF5AA9F0);
  static const infoContainer = Color(0xFF12395F);
  static const onInfoContainer = Color(0xFFBFE0FC);
  static const neutral = Color(0xFFA5B6CE);
  static const neutralContainer = Color(0xFF1D3559);
  static const onNeutralContainer = Color(0xFFC6D4E8);
}
