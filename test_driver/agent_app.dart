import 'package:flutter_driver/driver_extension.dart';

import 'package:tahfeez_ai/main.dart' as app;

void main() {
  // Enable Flutter Driver so the agent can drive the app (taps, text entry,
  // screenshots, DTD health checks). Debug builds only — never in release.
  enableFlutterDriverExtension();
  app.main();
}
