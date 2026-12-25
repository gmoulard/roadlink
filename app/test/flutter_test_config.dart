import 'dart:async';

import 'package:roadlink/screens/mignon.dart';

/// Le mignon redessine sans cesse (RG-APP-10) : `pumpAndSettle` ne finirait
/// jamais. Essayé à part (`mignon_test.dart`).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  mignonActif = false;
  await testMain();
}
