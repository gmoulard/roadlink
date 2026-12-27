import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:roadlink/reel/flux_gps.dart';
import 'package:roadlink/reel/frequence_gps.dart';

/// Flux continu du GPS (RG-SOR-15, D-89).
void main() {
  const cinqMin = Duration(minutes: 5);
  const uneSeconde = Duration(seconds: 1);

  late List<String> journal;
  late StreamController<int> gps;
  late FluxGps<int> flux;

  setUp(() {
    ecransGpsRapides.value = 0;
    journal = [];
    flux = FluxGps<int>(({required pas, required premierPlan}) {
      journal.add('ouvert ${pas.inSeconds} $premierPlan');
      gps = StreamController<int>(onCancel: () => journal.add('fermé'));
      return gps.stream;
    });
  });

  test('une mesure par seconde tant qu\'un écran est ouvert, écoute arrêtée '
      'à sa fermeture', () async {
    final vues = <int>[];
    final a = flux.ecouter().listen(vues.add);
    await pumpEventQueue();
    expect(journal, isEmpty, reason: 'aucun écran : aucune écoute');

    ecransGpsRapides.value++;
    await pumpEventQueue();
    expect(journal, ['ouvert 1 false']);
    expect(pasGps(), uneSeconde);
    gps.add(1);
    await pumpEventQueue();
    expect(vues, [1]);

    ecransGpsRapides.value--;
    await pumpEventQueue();
    expect(journal, ['ouvert 1 false', 'fermé']);
    await a.cancel();
  });

  test(
    'application hors de l\'écran : plus de mesure par seconde (D-85)',
    () async {
      final n = flux.navigation(cinqMin).listen((_) {});
      final e = flux.ecouter().listen((_) {});
      ecransGpsRapides.value++;
      await pumpEventQueue();
      applicationVisible.value = false;
      await pumpEventQueue();
      expect(journal.last, 'ouvert 300 true');
      applicationVisible.value = true;
      await pumpEventQueue();
      expect(journal.last, 'ouvert 1 true');
      ecransGpsRapides.value--;
      await e.cancel();
      await n.cancel();
    },
  );

  test('pendant une navigation : un seul flux, rouvert à 1 s puis revenu à '
      'la fréquence de la navigation', () async {
    final nav = <int>[], direct = <int>[];
    final n = flux.navigation(cinqMin).listen(nav.add);
    final e = flux.ecouter().listen(direct.add);
    await pumpEventQueue();
    expect(journal, ['ouvert 300 true']);

    ecransGpsRapides.value++;
    await pumpEventQueue();
    expect(journal.sublist(1), ['fermé', 'ouvert 1 true']);
    gps.add(2);
    await pumpEventQueue();
    expect(nav, [2]);
    expect(direct, [2]);

    ecransGpsRapides.value--;
    await pumpEventQueue();
    expect(journal.sublist(3), ['fermé', 'ouvert 300 true']);

    await e.cancel();
    await n.cancel();
    await pumpEventQueue();
    expect(journal.last, 'fermé');
  });
}
