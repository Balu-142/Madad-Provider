import 'package:flutter/material.dart';

ThemeData dark = ThemeData(
  fontFamily: 'Roboto',
  primaryColor: const Color(0xFF5D2E95), // Purple
  primaryColorLight: const Color(0xFFB38937), // Gold (optional, or use a lighter purple)
  primaryColorDark: const Color(0xFF3E2066), // Darker purple
  scaffoldBackgroundColor: const Color(0xFF010d15),
  cardColor: const Color(0xff0c131e),

  shadowColor: const Color(0xFF4a5361),
  canvasColor: const Color(0xff132131),

  secondaryHeaderColor: const Color(0xFFB38937), // Gold
  disabledColor: const Color(0xFF484848),
  brightness: Brightness.dark,
  hintColor: const Color(0xFF7F7C7C),
  focusColor: const Color(0xFF383838),
  hoverColor: const Color(0xFF5D2E95), // Purple
  timePickerTheme: const TimePickerThemeData(backgroundColor: Color(0xFF10324a)),
  datePickerTheme: const DatePickerThemeData(backgroundColor: Color(0xFF10324a)),
  colorScheme: const ColorScheme.dark(
    primary: Color(0xFF5D2E95), // Purple
    onPrimary: Color(0xffeef1ef),
    secondary: Color(0xFFB38937), // Gold
    onSecondary: Color(0xff2A45D3),
    tertiary: Color(0xffF58F2A),
    onTertiary: Color(0xFFffda6d),
    onSecondaryContainer: Color(0xFF3E9665),
  ).copyWith(surface: const Color(0xFF010d15)).copyWith(error: const Color(0xFFdd3135)),

  dividerTheme: const DividerThemeData(thickness: 0.5),
);
