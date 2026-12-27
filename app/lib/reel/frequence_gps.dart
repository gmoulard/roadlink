import 'dart:async';

import 'package:flutter/foundation.dart';

/// Fréquence des mesures du GPS dans l'application (RG-SOR-15, D-76 ; NL-RG-NAV-70, NL-D-447) :
/// toutes les [pasGpsRapide], en écoute continue (D-89), tant que
/// « Instruments » est à l'écran, toutes les
/// [pasGpsLent] sinon. Sans effet sur la fréquence d'envoi des positions
/// de la navigation au serveur, qui suit son propre flux.
const pasGpsRapide = Duration(seconds: 1);
const pasGpsLent = Duration(minutes: 5);

/// Nombre d'écrans ouverts qui demandent les mesures rapides.
final ecransGpsRapides = ValueNotifier<int>(0);

/// Faux quand l'application n'est plus à l'écran (téléphone verrouillé,
/// autre application) : un écran rapide resté ouvert ne compte plus (D-85).
final applicationVisible = ValueNotifier<bool>(true);

/// Intervalle courant entre deux mesures.
Duration pasGps() => applicationVisible.value && ecransGpsRapides.value > 0
    ? pasGpsRapide
    : pasGpsLent;

/// Attend la prochaine mesure, [pasGps] après [derniere] ; l'ouverture ou
/// la fermeture d'un écran rapide recalcule l'attente aussitôt.
Future<void> attendreMesureGps(
  DateTime derniere, {
  DateTime Function()? maintenant,
}) async {
  final now = maintenant ?? DateTime.now;
  while (true) {
    final reste = derniere.add(pasGps()).difference(now());
    if (reste <= Duration.zero) return;
    final fin = Completer<void>();
    void reveil() {
      if (!fin.isCompleted) fin.complete();
    }

    final changements = Listenable.merge([
      ecransGpsRapides,
      applicationVisible,
    ]);
    changements.addListener(reveil);
    final t = Timer(reste, reveil);
    await fin.future;
    t.cancel();
    changements.removeListener(reveil);
  }
}
