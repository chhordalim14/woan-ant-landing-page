// dart format off
// ignore_for_file: type=lint

import 'package:jaspr/client.dart';

import 'package:woan_ant/pages/about.dart' deferred as _about;
import 'package:woan_ant/pages/home.dart' deferred as _home;

ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'about': ClientLoader((p) => _about.About(), loader: _about.loadLibrary),
    'home': ClientLoader((p) => _home.Home(), loader: _home.loadLibrary),
  },
);