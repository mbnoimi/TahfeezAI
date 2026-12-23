import 'dart:async';

import 'package:flutter/foundation.dart';

import 'app/bootstrap.dart';

import 'package:marionette_flutter/marionette_flutter.dart';

void main() {
  // The released web app writes nothing to the browser's console (its
  // messages, and its libraries'); debug and profile builds keep them.
  if (kIsWeb && kReleaseMode) {
    debugPrint = (String? message, {int? wrapWidth}) {};
    runZoned(
      bootstrap,
      zoneSpecification: ZoneSpecification(print: (_, _, _, _) {}),
    );
    return;
  }

  if (kDebugMode) {
    MarionetteBinding.ensureInitialized();
  }
  bootstrap();
}
