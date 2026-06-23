// lib/styles.dart
//
// Import this file in web/main.dart so ALL component @css blocks are collected
// by the Jaspr build system before the app renders.
//
// Add this to web/main.dart:
//   import 'package:your_app/styles.dart';
//
// Jaspr collects @css from files that are transitively imported by main.dart.
// Page components loaded only via Router are NOT auto-discovered, so we must
// import them here explicitly.

import 'package:jaspr/dom.dart';
import 'package:woan_ant/components/footer.dart';
import 'package:woan_ant/components/header.dart';
import 'package:woan_ant/constants/theme.dart';
import 'package:woan_ant/pages/about.dart';
import 'package:woan_ant/pages/home.dart';

// This getter is never called at runtime — its only purpose is to force
// the Dart compiler to keep the imports alive so Jaspr's build step
// can discover every @css annotation in the import graph.
List<StyleRule> get allStyles => [
  ...styles, // theme.dart global styles
  ...Header.styles,
  ...Footer.styles,
  ...Home.styles,
  ...About.styles,
];
