import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:roadlink/depot/depot.dart';
import 'package:roadlink/reel/base_locale.dart';
import 'package:roadlink/reel/journal_gps.dart';

import 'faux_serveur.dart';

MesureVitesse mesure(int s, {double v = 3}) => MesureVitesse(
  heure: DateTime(2026, 12, 18, 10).add(Duration(seconds: s)),
  metresParSeconde: v,
  degres: 90,
  latitude: 47.38,
  longitude: -2.95 + s / 10000,
  precisionMetres: 5,
);

/// Comme le flux du téléphone : la fermeture n'aboutit qu'à la mesure
/// suivante (jusqu'à 5 minutes hors de « Instruments »).
class _GpsLentAFermer extends FauxGps {
  @override
  Stream<MesureVitesse> mesuresVitesse() =>
      StreamController<MesureVitesse>(onCancel: () => Completer<void>().future)
          .stream;
}

void main() {
  test('RG-SOR-15 : journal gardé, relu, vidé à la sortie suivante', () async {
    final base = BaseMemoire();
    final gps = FauxGps();
    final j = JournalGps(base: base, positions: gps);
    await j.suivre('n1');
    gps.vitesses.add(mesure(1));
    gps.vitesses.add(mesure(2));
    gps.vitesses.add(mesure(2));
    await Future<void>.delayed(Duration.zero);
    expect(j.pour('n1'), hasLength(2));
    expect(j.pour('autre'), isEmpty);
    await j.suivre(null);
    expect(j.pour('n1'), hasLength(2));
    j.dispose();

    // Redémarrage de l'application : journal relu.
    final relu = JournalGps(base: base, positions: gps);
    await relu.suivre('n1');
    expect(relu.pour('n1'), hasLength(2));
    expect(relu.pour('n1').last.longitude, closeTo(-2.9498, 1e-9));

    // Navigation suivante : journal vidé.
    await relu.suivre('n2');
    expect(relu.pour('n2'), isEmpty);
    relu.dispose();
    final encore = JournalGps(base: base, positions: gps);
    await encore.suivre('n1');
    expect(encore.pour('n1'), isEmpty);
    encore.dispose();
  });

  test('RG-SOR-15 : un flux lent à se fermer ne retarde pas la sortie '
      'suivante', () async {
    final j = JournalGps(base: BaseMemoire(), positions: _GpsLentAFermer());
    await j.suivre('n1');
    await j.suivre(null).timeout(const Duration(seconds: 1));
    await j.suivre('n2').timeout(const Duration(seconds: 1));
    expect(j.navigationId, 'n2');
    j.dispose();
  });

  test('rejouerMesures : chaque mesure, puis chaque seconde', () {
    final vues = <int>[];
    final secondes = <DateTime>[];
    rejouerMesures(
      [mesure(0), mesure(2), mesure(10)],
      DateTime(2026, 12, 18, 10, 0, 5),
      ajouter: (m) => vues.add(m.heure.second),
      chaqueSeconde: secondes.add,
    );
    expect(vues, [0, 2, 10]);
    expect(secondes, hasLength(5));
  });
}
