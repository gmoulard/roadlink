import 'package:flutter_test/flutter_test.dart';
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

  test('au plus un point par minute, dans l\'ordre', () {
    EvenementLocal s(int secondes) => EvenementLocal(
      id: '$secondes',
      type: 'position_manuelle',
      heure: depart.add(Duration(seconds: secondes)),
      position: PositionGps(
        latitude: 47,
        longitude: -2.9,
        heureAcquisition: depart.add(Duration(seconds: secondes)),
      ),
    );
    final p = pointsMarche([s(130), s(0), s(30), s(60), s(90)], const []);
    expect(
      [for (final x in p) x.heure.difference(depart).inSeconds],
      [0, 60, 130],
    );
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
