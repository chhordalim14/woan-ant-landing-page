/// The entrypoint for the **server** environment.
library;

// Server-specific Jaspr import.
import 'package:jaspr/server.dart';

// Imports the [App] component.
import 'app.dart';

// This file is generated automatically by Jaspr, do not remove or edit.
import 'main.server.options.dart';

void main() {
  // Initializes the server environment with the generated default options.
  Jaspr.initializeApp(
    options: defaultServerOptions,
  );

  // Document renders <html>, <head>, <body>.
  // We pass NO styles here — all styles are collected via
  // defaultServerOptions.styles so every @css block is included.
  runApp(
    Document(
      title: 'Woan Ant',
      body: App(),
    ),
  );
}
