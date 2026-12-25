import 'package:flutter_test/flutter_test.dart';
import 'package:roadlink/reel/frequence_gps.dart';

void main() {
  test('RG-SOR-15 : 1 seconde sur les écrans rapides, 5 minutes ailleurs', () {
    expect(pasGps(), const Duration(minutes: 5));
    ecransGpsRapides.value++;
    expect(pasGps(), const Duration(seconds: 1));
    ecransGpsRapides.value--;
    expect(pasGps(), const Duration(minutes: 5));
  });

  test(
    "RG-SOR-15 : l'ouverture d'un écran rapide raccourcit l'attente",
    () async {
      final debut = DateTime.now();
      final attente = attendreMesureGps(
        debut.subtract(const Duration(seconds: 10)),
      );
      ecransGpsRapides.value++;
      await attente.timeout(const Duration(seconds: 2));
      ecransGpsRapides.value--;
    },
  );

  test('RG-SOR-15 : application hors de l\'écran, 5 minutes', () {
    ecransGpsRapides.value++;
    applicationVisible.value = false;
    expect(pasGps(), pasGpsLent);
    applicationVisible.value = true;
    expect(pasGps(), pasGpsRapide);
    ecransGpsRapides.value--;
  });
}
