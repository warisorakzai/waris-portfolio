// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

const fontFamily = 'Poppins';

final themeLight = ThemeData(
  primaryColorLight: const Color(0xffffdf00),
  brightness: Brightness.light,
  primaryColor: const Color(0xffffdf00),
  highlightColor: Colors.black,
  canvasColor: Colors.white,
  fontFamily: fontFamily,
  splashColor: Colors.transparent,
  scaffoldBackgroundColor: Colors.white,
  colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red)
      .copyWith(
        secondary: Colors.black,
        brightness: Brightness.light,
      )
      .copyWith(background: Colors.white),
);

final themeDark = ThemeData(
  brightness: Brightness.dark,
  primaryColorDark: const Color(0xffffdf00),
  primaryColor: const Color(0xffffdf00),
  highlightColor: const Color(0xffffdf00),
  canvasColor: Colors.grey[900], // Change canvasColor to a dark color
  fontFamily: fontFamily,
  splashColor: Colors.transparent,
  scaffoldBackgroundColor: Colors.black,
  colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red)
      .copyWith(
        secondary: const Color(0xffffdf00),
        brightness: Brightness.dark,
        // to adjust text colors here
        onPrimary: Colors.white, // Text color on primary color
        onSecondary: Colors.white, // Text color on secondary color
        onBackground: Colors.white, // Text color on background
        onSurface: Colors.white, // Text color on surface
      )
      .copyWith(background: Colors.grey[800]),
);
