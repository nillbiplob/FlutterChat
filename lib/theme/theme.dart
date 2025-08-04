import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone/theme/color_theme.dart';
import 'package:whatsapp_clone/theme/text_theme.dart';

// Custom ThemeData container for access to custom colors and text theme
class CustomThemeData {
  final CustomTextTheme textTheme = CustomTextTheme();
  final ColorTheme colorTheme;

  CustomThemeData({required bool isDarkTheme})
      : colorTheme =
            isDarkTheme ? ColorTheme.fromDark() : ColorTheme.fromLight();
}

// Provide ThemeData for Riverpod
final themeProvider = Provider<ThemeData>((ref) => lightTheme);
final darkThemeProvider = Provider<ThemeData>((ref) => darkTheme);

// CustomThemeData singletons (used in extension)
final _customLightTheme = CustomThemeData(isDarkTheme: false);
final _customDarkTheme = CustomThemeData(isDarkTheme: true);

// THEME DEFINITIONS

final lightTheme = ThemeData(
  brightness: Brightness.light,
  dialogTheme: DialogThemeData(
    shape: RoundedRectangleBorder(
      side: BorderSide.none,
      borderRadius: BorderRadius.circular(4.0),
    ),
    backgroundColor: AppColorsLight.backgroundColor,
    titleTextStyle:
        const TextStyle(color: AppColorsLight.textColor1, fontSize: 16),
    contentTextStyle:
        const TextStyle(color: AppColorsLight.textColor1, fontSize: 16),
  ),
  appBarTheme: const AppBarTheme(
    elevation: 0.0,
    actionsIconTheme: IconThemeData(
      color: AppColorsLight.iconColor,
    ),
    backgroundColor: AppColorsLight.appBarColor,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: AppColorsLight.appBarColor,
      systemNavigationBarColor: AppColorsLight.backgroundColor,
      systemNavigationBarDividerColor: AppColorsLight.backgroundColor,
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColorsLight.greenColor,
    foregroundColor: Colors.white,
  ),
  scaffoldBackgroundColor: AppColorsLight.backgroundColor,
  iconTheme: const IconThemeData(color: AppColorsLight.iconColor),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColorsLight.greenColor,
  ),
  dividerTheme: const DividerThemeData(
    color: AppColorsLight.greyColor,
    thickness: 0.1,
  ),
  tabBarTheme: const TabBarThemeData(
    indicatorColor: AppColorsLight.indicatorColor,
    indicatorSize: TabBarIndicatorSize.tab,
    labelColor: AppColorsLight.selectedLabelColor,
    unselectedLabelColor: AppColorsLight.unselectedLabelColor,
    dividerHeight: 0,
  ),
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  dialogTheme: DialogThemeData(
    shape: RoundedRectangleBorder(
      side: BorderSide.none,
      borderRadius: BorderRadius.circular(4.0),
    ),
    backgroundColor: AppColorsDark.backgroundColor,
    titleTextStyle:
        const TextStyle(color: AppColorsDark.textColor1, fontSize: 16),
    contentTextStyle:
        const TextStyle(color: AppColorsDark.textColor1, fontSize: 16),
  ),
  appBarTheme: const AppBarTheme(
    elevation: 0.0,
    actionsIconTheme: IconThemeData(
      color: AppColorsDark.iconColor,
    ),
    backgroundColor: AppColorsDark.appBarColor,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.light,
      statusBarColor: AppColorsDark.appBarColor,
      systemNavigationBarColor: AppColorsDark.backgroundColor,
      systemNavigationBarDividerColor: AppColorsDark.backgroundColor,
    ),
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: AppColorsDark.indicatorColor,
    foregroundColor: Colors.white,
  ),
  scaffoldBackgroundColor: AppColorsDark.backgroundColor,
  iconTheme: const IconThemeData(color: AppColorsDark.iconColor),
  progressIndicatorTheme: const ProgressIndicatorThemeData(
    color: AppColorsDark.greenColor,
  ),
  dividerTheme: const DividerThemeData(
    color: AppColorsDark.greyColor,
    thickness: 0.1,
  ),
  tabBarTheme: const TabBarThemeData(
    indicatorColor: AppColorsDark.indicatorColor,
    indicatorSize: TabBarIndicatorSize.tab,
    labelColor: AppColorsDark.selectedLabelColor,
    unselectedLabelColor: AppColorsDark.unselectedLabelColor,
    dividerHeight: 0,
  ),
);

// EXTENSION for easy access to custom theme data
extension CustomTheme on ThemeData {
  CustomThemeData get custom =>
      brightness == Brightness.dark ? _customDarkTheme : _customLightTheme;

  AssetImage themedImage(String name) {
    final path =
        brightness == Brightness.dark ? 'assets/images/dark' : 'assets/images';
    return AssetImage('$path/$name');
  }
}
