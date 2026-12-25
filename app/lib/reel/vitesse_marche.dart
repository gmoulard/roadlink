import 'dart:math' as math;

import '../depot/depot.dart';
import 'conduite.dart';

/// Écart minimal entre deux points de « Vitesse » (RG-VIT-10) : un point par
/// seconde quand « Instruments » est ouvert ; sinon les points sont ceux du
/// logbook, toutes les 5 minutes. Un peu moins d'une seconde, pour ne pas
/// écarter une mesure arrivée légèrement en avance.
const pasVitesseMarche = Duration(milliseconds: 900);

/// Sous cette vitesse, en m/s (1 km/h), pendant [dureePause], c'est une
/// pause (RG-VIT-10).
const seuilPause = 1 / 3.6;
const dureePause = Duration(minutes: 1);

/// Au-delà de cet écart, la distance est celle entre les deux positions, et
/// non la vitesse mesurée par le GPS.
const ecartDense = Duration(seconds: 10);

/// Mesure du GPS écartée au-delà de ces imprécisions (mètres, m/s).
const precisionMaxMarche = 50.0;
const precisionMaxVitesseMarche = 1.0;

/// [vitesse] : mesurée par le GPS, en m/s ; vide pour une position du
/// logbook ou une mesure imprécise.
typedef PointMarche = ({
  DateTime heure,
  double latitude,
  double longitude,
  double? vitesse,
});

/// Trajet entre deux points successifs, à la vitesse moyenne [mps].
class SegmentMarche {
  const SegmentMarche(this.debut, this.fin, this.metres, {this.pause = false});
  final DateTime debut;
  final DateTime fin;
  final double metres;
  final bool pause;

  Duration get duree => fin.difference(debut);
  double get mps => metres * 1000 / duree.inMilliseconds;
}

/// Points de la sortie : positions du logbook et mesures du GPS, dans l'ordre,
/// au plus un par [pasVitesseMarche].
List<PointMarche> pointsMarche(
  Iterable<EvenementLocal> logbook,
  Iterable<MesureVitesse> gps,
) {
  final tous = <PointMarche>[
    for (final e in logbook)
      if (e.position case final p?)
        (
          heure: p.heureAcquisition,
          latitude: p.latitude,
          longitude: p.longitude,
          vitesse: null,
        ),
    for (final m in gps)
      if ((m.precisionMetres ?? 0) <= precisionMaxMarche)
        if ((m.latitude, m.longitude) case (final la?, final lo?))
          (
            heure: m.heure,
            latitude: la,
            longitude: lo,
            vitesse:
                m.metresParSeconde >= 0 &&
                    (m.precisionVitesse ?? 0) <= precisionMaxVitesseMarche
                ? m.metresParSeconde
                : null,
          ),
  ]..sort((a, b) => a.heure.compareTo(b.heure));
  final gardes = <PointMarche>[];
  for (final p in tous) {
    if (gardes.isEmpty ||
        p.heure.difference(gardes.last.heure) >= pasVitesseMarche) {
      gardes.add(p);
    }
  }
  return gardes;
}

/// Historique et moyennes (RG-VIT-10), en m/s.
class BilanMarche {
  BilanMarche(List<PointMarche> points) : segments = _segments(points);

  final List<SegmentMarche> segments;

  static List<SegmentMarche> _segments(List<PointMarche> points) {
    final s = <SegmentMarche>[];
    for (var i = 1; i < points.length; i++) {
      final a = points[i - 1], b = points[i];
      final d = b.heure.difference(a.heure);
      final v = b.vitesse ?? a.vitesse;
      s.add(
        SegmentMarche(
          a.heure,
          b.heure,
          d <= ecartDense && v != null
              ? v * d.inMilliseconds / 1000
              : _metres(a, b),
        ),
      );
    }
    // Pause : suite de segments lents d'au moins [dureePause] ; un arrêt de
    // quelques secondes n'en est pas une.
    var i = 0;
    while (i < s.length) {
      var j = i;
      while (j < s.length && s[j].mps < seuilPause) {
        j++;
      }
      if (j > i && s[j - 1].fin.difference(s[i].debut) >= dureePause) {
        for (var k = i; k < j; k++) {
          s[k] = SegmentMarche(s[k].debut, s[k].fin, s[k].metres, pause: true);
        }
      }
      i = j > i ? j : i + 1;
    }
    return s;
  }

  double get metres => segments.fold(0, (t, s) => t + s.metres);
  Duration get duree => segments.fold(Duration.zero, (t, s) => t + s.duree);
  Duration get pauses =>
      segments.where((s) => s.pause).fold(Duration.zero, (t, s) => t + s.duree);

  /// Moyenne, pauses comprises.
  double? get moyenne => _vitesse(metres, duree);

  /// Moyenne en mouvement, sans les pauses.
  double? get moyenneSansPauses => _vitesse(
    segments.where((s) => !s.pause).fold(0, (t, s) => t + s.metres),
    duree - pauses,
  );

  /// Plus haute vitesse d'un segment ; 0 sans segment.
  double get max => segments.fold(0, (m, s) => math.max(m, s.mps));

  static double? _vitesse(double metres, Duration d) =>
      d > Duration.zero ? metres * 1000 / d.inMilliseconds : null;

  static double _metres(PointMarche a, PointMarche b) {
    double rad(double d) => d * math.pi / 180;
    final dLat = rad(b.latitude - a.latitude);
    final dLon = rad(b.longitude - a.longitude);
    final h =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(a.latitude)) *
            math.cos(rad(b.latitude)) *
            math.pow(math.sin(dLon / 2), 2);
    return 2 * 6371000 * math.asin(math.min(1, math.sqrt(h)));
  }
}

/// Graduation du cadran : de 0 à [fin] (la vitesse maximale plus 10 %), un
/// nombre tous les [pas].
({double fin, double pas}) echelleCadran(double max, double plancher) {
  final fin = math.max(max, plancher) * 1.1;
  const pas = [1.0, 2.0, 5.0, 10.0, 20.0, 50.0, 100.0];
  return (
    fin: fin,
    pas: pas.firstWhere((p) => fin / p <= 10, orElse: () => 100),
  );
}
