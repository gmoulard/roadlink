import 'package:flutter_test/flutter_test.dart';
import 'package:roadlink/depot/depot.dart' show MesureVitesse;
import 'package:roadlink/depot/modeles.dart' show PositionGps;
import 'package:roadlink/reel/conduite.dart';
import 'package:roadlink/reel/vitesse_marche.dart';

/// « Vitesse » des instruments (RG-VIT-09, RG-VIT-10).
void main() {
  final depart = DateTime(2026, 12, 25, 10);
  // 0,0009° de latitude : 100 m environ.
  EvenementLocal position(int minute, double latitude) => EvenementLocal(
    id: '$minute',
    type: 'position_automatique',
    heure: depart.add(Duration(minutes: minute)),
    position: PositionGps(
      latitude: latitude,
      longitude: -2.9,
      heureAcquisition: depart.add(Duration(minutes: minute)),
    ),
  );

  test('moyennes avec et sans les pauses, maximum', () {
    final b = BilanMarche(
      pointsMarche([
        position(0, 47),
        position(5, 47.0036), // 400 m en 5 min : 4,8 km/h
        position(10, 47.0036), // pause
        position(15, 47.009), // 600 m en 5 min : 7,2 km/h
      ], const []),
    );
    expect(b.metres, closeTo(1000, 5));
    expect(b.duree, const Duration(minutes: 15));
    expect(b.pauses, const Duration(minutes: 5));
    expect(b.moyenne! * 3.6, closeTo(4, .1));
    expect(b.moyenneSansPauses! * 3.6, closeTo(6, .1));
    expect(b.max * 3.6, closeTo(7.2, .1));
  });

  MesureVitesse mesure(int seconde, double vitesse) => MesureVitesse(
    heure: depart.add(Duration(seconds: seconde)),
    metresParSeconde: vitesse,
    degres: -1,
    latitude: 47,
    longitude: -2.9,
  );

  test('un point par seconde, à la vitesse mesurée par le GPS', () {
    final p = pointsMarche(const [], [
      for (var s = 0; s <= 10; s++) mesure(s, 1.5),
    ]);
    expect(p.length, 11);
    final b = BilanMarche(p);
    expect(b.metres, closeTo(15, .001));
    expect(b.max, closeTo(1.5, .001));
  });

  test('arrêt de 30 s : pas une pause ; d\'une minute : une pause', () {
    BilanMarche arret(int secondes) => BilanMarche(
      pointsMarche(const [], [
        for (var s = 0; s <= 120; s++)
          mesure(s, s > 20 && s <= 20 + secondes ? 0 : 1.5),
      ]),
    );
    expect(arret(30).pauses, Duration.zero);
    expect(arret(60).pauses, const Duration(seconds: 60));
  });

  // Plein nord à [ms] m/s, une mesure par seconde, le GPS annonçant
  // [vitesseGps] ; [bruit] : erreur de position, en mètres.
  BilanMarche marche(
    double ms,
    double vitesseGps, {
    double? incertitude = 0.2,
    int secondes = 600,
    double Function(int)? bruit,
  }) => BilanMarche(
    pointsMarche(const [], [
      for (var s = 0; s <= secondes; s++)
        MesureVitesse(
          heure: depart.add(Duration(seconds: s)),
          metresParSeconde: vitesseGps,
          degres: -1,
          latitude: 47 + (ms * s + (bruit?.call(s) ?? 0)) / 111195,
          longitude: -2.9,
          precisionMetres: 5,
          precisionVitesse: incertitude,
        ),
    ]),
  );

  group('vitesse du GPS fausse ou peu fiable (RG-VIT-10, D-90)', () {
    test('Redmi à vélo : 0,3 nœud annoncé à 5 nœuds', () {
      final b = marche(2.57, 0.15);
      expect(b.metres, closeTo(2.57 * 600, 40));
      expect(b.moyenne, closeTo(2.57, 0.1));
      expect(b.max, closeTo(2.57, 0.1));
      expect(b.pauses, Duration.zero);
    });

    test('Redmi à pied, 4 km/h : ni pause ni distance perdue', () {
      final b = marche(1.11, 0.1, bruit: (s) => s.isEven ? 2 : -2);
      expect(b.metres, closeTo(666, 50));
      expect(b.max, closeTo(1.11, 0.3));
      expect(b.pauses, Duration.zero);
    });

    test('marche lente, 2 km/h, incertitude forte', () {
      final b = marche(0.56, 0.05, incertitude: 2);
      expect(b.metres, closeTo(336, 30));
      expect(b.moyenneSansPauses, closeTo(0.56, 0.05));
      expect(b.pauses, Duration.zero);
    });

    for (final incertitude in [2.0, 0.2]) {
      test('arrêt, positions bruitées, incertitude $incertitude m/s', () {
        // Bruit de ± 6 m et un saut de 25 m toutes les 47 s.
        final b = marche(
          0,
          0,
          incertitude: incertitude,
          bruit: (s) => s % 47 == 46 ? 25 : 6.0 * ((s * 7) % 11 - 5) / 5,
        );
        expect(b.metres, 0);
        expect(b.max, 0);
        expect(b.moyenneSansPauses, isNull);
        expect(b.pauses, b.duree);
      });
    }

    test('GPS juste et fiable : sa vitesse est gardée', () {
      final b = marche(1.2, 1.1, bruit: (s) => s.isEven ? 2 : -2);
      expect(b.metres, closeTo(660, .001));
      expect(b.max, closeTo(1.1, .001));
    });
  });

  test('sans point : ni moyenne ni maximum', () {
    final b = BilanMarche(const []);
    expect(b.moyenne, isNull);
    expect(b.moyenneSansPauses, isNull);
    expect(b.max, 0);
  });

  test('cadran : maximum plus 10 %, jamais sous le plancher', () {
    expect(echelleCadran(6.8, 5).fin, closeTo(7.48, .001));
    expect(echelleCadran(6.8, 5).pas, 1);
    expect(echelleCadran(0, 5).fin, closeTo(5.5, .001));
    expect(echelleCadran(40, 5).pas, 5);
  });
}
