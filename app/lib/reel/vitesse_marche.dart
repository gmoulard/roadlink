import 'dart:math' as math;

import '../depot/depot.dart';
import 'conduite.dart';

/// Écart minimal entre deux points de « Vitesse de marche » (RG-VIT-10) :
/// une mesure par minute quand le GPS est dense (instrument ouvert) ; sinon
/// les points sont ceux du logbook, toutes les 5 minutes.
const pasVitesseMarche = Duration(minutes: 1);

/// Sous cette vitesse, en m/s (1 km/h), le segment est une pause (RG-VIT-10).
const seuilPause = 1 / 3.6;

/// Mesure du GPS écartée au-delà de cette imprécision, en mètres.
const precisionMaxMarche = 50.0;

typedef PointMarche = ({DateTime heure, double latitude, double longitude});

/// Trajet entre deux points successifs, à la vitesse moyenne [mps].
class SegmentMarche {
  const SegmentMarche(this.debut, this.fin, this.metres);
  final DateTime debut;
  final DateTime fin;
  final double metres;

  Duration get duree => fin.difference(debut);
  double get mps => metres * 1000 / duree.inMilliseconds;
  bool get pause => mps < seuilPause;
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
        ),
    for (final m in gps)
      if ((m.precisionMetres ?? 0) <= precisionMaxMarche)
        if ((m.latitude, m.longitude) case (final la?, final lo?))
          (heure: m.heure, latitude: la, longitude: lo),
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
  BilanMarche(List<PointMarche> points)
    : segments = [
        for (var i = 1; i < points.length; i++)
          SegmentMarche(
            points[i - 1].heure,
            points[i].heure,
            _metres(points[i - 1], points[i]),
          ),
      ];

  final List<SegmentMarche> segments;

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
