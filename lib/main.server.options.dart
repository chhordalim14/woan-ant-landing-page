// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:woan_ant/components/header.dart' as _header;
import 'package:woan_ant/components/footer.dart' as _footer;
import 'package:woan_ant/constants/theme.dart' as _theme;
import 'package:woan_ant/pages/about.dart' as _about;
import 'package:woan_ant/pages/home.dart' as _home;
import 'package:woan_ant/app.dart' as _app;

ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    // Only @client components go here
    _about.About: ClientTarget<_about.About>('about'),
    _home.Home: ClientTarget<_home.Home>('home'),
    // Footer has NO @client so it does NOT appear here
  },
  styles: () => [
    ..._theme.styles,
    ..._app.App.styles,
    ..._header.Header.styles,
    ..._footer.Footer.styles,  // included for styles only, not a client target
    ..._home.Home.styles,
    ..._about.About.styles,
  ],
);