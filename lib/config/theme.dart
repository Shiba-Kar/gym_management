import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return FlexThemeData.light(
      scheme: FlexScheme.deepPurple,
      surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
      blendLevel: 7,
      subThemesData: const FlexSubThemesData(
        blendOnLevel: 10,
        blendOnColors: false,
        cardElevation: 2,
        cardRadius: 12,
        inputDecoratorRadius: 12,
        elevatedButtonSchemeColor: SchemeColor.primary,
        elevatedButtonSecondarySchemeColor: SchemeColor.onPrimary,
        outlinedButtonOutlineSchemeColor: SchemeColor.primary,
        toggleButtonsSchemeColor: SchemeColor.primary,
        segmentedButtonSchemeColor: SchemeColor.primary,
        bottomNavigationBarSelectedLabelSchemeColor: SchemeColor.primary,
        bottomNavigationBarSelectedIconSchemeColor: SchemeColor.primary,
        navigationBarSelectedLabelSchemeColor: SchemeColor.primary,
        navigationBarSelectedIconSchemeColor: SchemeColor.primary,
        navigationRailSelectedLabelSchemeColor: SchemeColor.primary,
        navigationRailSelectedIconSchemeColor: SchemeColor.primary,
        navigationRailIndicatorSchemeColor: SchemeColor.primary,
        inputDecoratorBorderSchemeColor: SchemeColor.outline,
        inputDecoratorPrefixIconSchemeColor: SchemeColor.primary,
        fabUseShape: true,
        fabAlwaysCircular: true,
        fabRadius: 16,
        chipSchemeColor: SchemeColor.primary,
        chipSelectedSchemeColor: SchemeColor.primary,
        chipDeleteIconSchemeColor: SchemeColor.onPrimary,
        popupMenuRadius: 8,
        popupMenuElevation: 3,
        dialogRadius: 16,
        timePickerDialogRadius: 16,
        bottomSheetRadius: 16,
        snackBarRadius: 8,
        snackBarElevation: 6,
        snackBarBackgroundSchemeColor: SchemeColor.inverseSurface,
        snackBarActionSchemeColor: SchemeColor.inversePrimary,
        appBarScrolledUnderElevation: 3,
        tabBarItemSchemeColor: SchemeColor.primary,
        tabBarUnselectedItemSchemeColor: SchemeColor.onSurfaceVariant,
        tabBarIndicatorSchemeColor: SchemeColor.primary,
        drawerRadius: 16,
        drawerElevation: 16,
        drawerWidth: 304,
        drawerBackgroundSchemeColor: SchemeColor.surface,
        bottomNavigationBarElevation: 8,
        bottomNavigationBarBackgroundSchemeColor: SchemeColor.surface,
        bottomNavigationBarUnselectedLabelSchemeColor:
            SchemeColor.onSurfaceVariant,
        bottomNavigationBarUnselectedIconSchemeColor:
            SchemeColor.onSurfaceVariant,
        bottomNavigationBarType: BottomNavigationBarType.fixed,
        navigationBarElevation: 0,
        navigationBarHeight: 80,
        navigationBarLabelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,
        navigationBarBackgroundSchemeColor: SchemeColor.surface,
        navigationBarIndicatorSchemeColor: SchemeColor.primary,
        navigationBarUnselectedLabelSchemeColor: SchemeColor.onSurfaceVariant,
        navigationBarUnselectedIconSchemeColor: SchemeColor.onSurfaceVariant,
        navigationRailBackgroundSchemeColor: SchemeColor.surface,
        navigationRailElevation: 0,
        navigationRailUnselectedLabelSchemeColor: SchemeColor.onSurfaceVariant,
        navigationRailUnselectedIconSchemeColor: SchemeColor.onSurfaceVariant,
        navigationRailLabelType: NavigationRailLabelType.none,
        useInputDecoratorThemeInDialogs: true,
      ),
      visualDensity: VisualDensity.comfortable,
      useMaterial3: true,
      swapColors: true,
      lightIsWhite: true,
    );
  }

  static ThemeData get darkTheme {
    return FlexThemeData.dark(
      scheme: FlexScheme.deepPurple,
      surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
      blendLevel: 13,
      subThemesData: const FlexSubThemesData(
        blendOnLevel: 20,
        cardElevation: 2,
        cardRadius: 12,
        inputDecoratorRadius: 12,
        elevatedButtonSchemeColor: SchemeColor.primary,
        elevatedButtonSecondarySchemeColor: SchemeColor.onPrimary,
        outlinedButtonOutlineSchemeColor: SchemeColor.primary,
        toggleButtonsSchemeColor: SchemeColor.primary,
        segmentedButtonSchemeColor: SchemeColor.primary,
        bottomNavigationBarSelectedLabelSchemeColor: SchemeColor.primary,
        bottomNavigationBarSelectedIconSchemeColor: SchemeColor.primary,
        navigationBarSelectedLabelSchemeColor: SchemeColor.primary,
        navigationBarSelectedIconSchemeColor: SchemeColor.primary,
        navigationRailSelectedLabelSchemeColor: SchemeColor.primary,
        navigationRailSelectedIconSchemeColor: SchemeColor.primary,
        navigationRailIndicatorSchemeColor: SchemeColor.primary,
        inputDecoratorBorderSchemeColor: SchemeColor.outline,
        inputDecoratorPrefixIconSchemeColor: SchemeColor.primary,
        fabUseShape: true,
        fabAlwaysCircular: true,
        fabRadius: 16,
        chipSchemeColor: SchemeColor.primary,
        chipSelectedSchemeColor: SchemeColor.primary,
        chipDeleteIconSchemeColor: SchemeColor.onPrimary,
        popupMenuRadius: 8,
        popupMenuElevation: 3,
        dialogRadius: 16,
        timePickerDialogRadius: 16,
        bottomSheetRadius: 16,
        snackBarRadius: 8,
        snackBarElevation: 6,
        snackBarBackgroundSchemeColor: SchemeColor.inverseSurface,
        snackBarActionSchemeColor: SchemeColor.inversePrimary,
        appBarScrolledUnderElevation: 3,
        tabBarItemSchemeColor: SchemeColor.primary,
        tabBarUnselectedItemSchemeColor: SchemeColor.onSurfaceVariant,
        tabBarIndicatorSchemeColor: SchemeColor.primary,
        drawerRadius: 16,
        drawerElevation: 16,
        drawerWidth: 304,
        drawerBackgroundSchemeColor: SchemeColor.surface,
        bottomNavigationBarElevation: 8,
        bottomNavigationBarBackgroundSchemeColor: SchemeColor.surface,
        bottomNavigationBarUnselectedLabelSchemeColor:
            SchemeColor.onSurfaceVariant,
        bottomNavigationBarUnselectedIconSchemeColor:
            SchemeColor.onSurfaceVariant,
        bottomNavigationBarType: BottomNavigationBarType.fixed,
        navigationBarElevation: 0,
        navigationBarHeight: 80,
        navigationBarLabelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,
        navigationBarBackgroundSchemeColor: SchemeColor.surface,
        navigationBarIndicatorSchemeColor: SchemeColor.primary,
        navigationBarUnselectedLabelSchemeColor: SchemeColor.onSurfaceVariant,
        navigationBarUnselectedIconSchemeColor: SchemeColor.onSurfaceVariant,
        navigationRailBackgroundSchemeColor: SchemeColor.surface,
        navigationRailElevation: 0,
        navigationRailUnselectedLabelSchemeColor: SchemeColor.onSurfaceVariant,
        navigationRailUnselectedIconSchemeColor: SchemeColor.onSurfaceVariant,
        navigationRailLabelType: NavigationRailLabelType.none,
        useInputDecoratorThemeInDialogs: true,
      ),
      visualDensity: VisualDensity.comfortable,
      useMaterial3: true,
      swapColors: true,
    );
  }

  // Custom color scheme for gym management
  static const Color primaryColor = Color(0xFF6B46C1);
  static const Color secondaryColor = Color(0xFF38B2AC);
  static const Color accentColor = Color(0xFFF56565);
  static const Color successColor = Color(0xFF48BB78);
  static const Color warningColor = Color(0xFFED8936);
  static const Color errorColor = Color(0xFFE53E3E);
  static const Color infoColor = Color(0xFF4299E1);

  // Status colors
  static const Color statusOpenColor = Color(0xFF4299E1);
  static const Color statusAssignedColor = Color(0xFFED8936);
  static const Color statusInProgressColor = Color(0xFF48BB78);
  static const Color statusCompletedColor = Color(0xFF38A169);
  static const Color statusCancelledColor = Color(0xFFE53E3E);
  static const Color statusOnHoldColor = Color(0xFFA0AEC0);

  // Priority colors
  static const Color priorityLowColor = Color(0xFF48BB78);
  static const Color priorityMediumColor = Color(0xFFED8936);
  static const Color priorityHighColor = Color(0xFFF56565);
  static const Color priorityUrgentColor = Color(0xFFE53E3E);
  static const Color priorityCriticalColor = Color(0xFF9F7AEA);
}
