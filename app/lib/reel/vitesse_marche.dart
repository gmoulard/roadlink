import 'dart:math' as math;

import '../depot/depot.dart';
import 'conduite.dart';
import 'filtre_vitesse.dart';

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

/// Position écartée au-delà de cette imprécision (mètres).
const precisionMaxMarche = 50.0;

/// [vitesse] : mesurée par le GPS, en m/s ; vide pour une position du
/// logbook ou une vitesse peu fiable (incertitude au-delà de celle du filtre
/// instantané, RG-VIT-09). [precision] : de la position, en mètres.
typedef PointMarche = ({
  DateTime heure,
  double latitude,
  double longitude,
  double? vitesse,
  double? precision,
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
          precision: p.precisionMetres,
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
                    (m.precisionVitesse ?? 0) <=
                        FiltreVitesseRoute.precisionMaxVitesse
                ? m.metresParSeconde
                : null,
            precision: m.precisionMetres,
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

  /// Distance de chaque intervalle, par tronçons (RG-VIT-10, D-90) : un
  /// tronçon se ferme quand la position s'est assez éloignée de son début
  /// (arrêt sinon, après [dureePause] à moins de 15 m, ce qui ne compte
  /// aucune distance : le bruit des positions n'en fait pas). La vitesse du
  /// GPS y est gardée, sauf où elle manque ou est peu fiable, et sur tout le
  /// tronçon quand elle contredit le déplacement.
  static List<SegmentMarche> _segments(List<PointMarche> points) {
    final s = <SegmentMarche>[];
    var debut = 0;
    for (var i = 1; i < points.length; i++) {
      final a = points[debut], b = points[i];
      final duree = b.heure.difference(a.heure);
      if (duree < FiltreVitesseRoute.fenetreSecours) continue;
      final distance = _metres(a, b);
      final seuil = math.max(
        FiltreVitesseRoute.deplacementMin,
        (a.precision ?? FiltreVitesseRoute.precisionSupposee) +
            (b.precision ?? FiltreVitesseRoute.precisionSupposee),
      );
      final longue = duree >= dureePause;
      if (longue && distance < FiltreVitesseRoute.deplacementMin) {
        _troncon(s, points, debut, i, 0, confirme: false);
      } else if (distance >= seuil && !_saut(points, debut, i, distance)) {
        final confirme = _confirme(points, debut, i, distance);
        // Saut possible du GPS : on attend la suite.
        if (!confirme && !longue) continue;
        _troncon(s, points, debut, i, distance, confirme: confirme);
      } else {
        continue;
      }
      debut = i;
    }
    // Fin de la sortie, pas encore tranchée par les positions : la vitesse
    // du GPS ; sans elle, rien n'est compté avant [dureePause].
    final dernier = points.length - 1;
    if (dernier > debut) {
      final longue =
          points[dernier].heure.difference(points[debut].heure) >= dureePause;
      _troncon(s, points, debut, dernier, longue ? 0 : null, confirme: false);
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

  /// Saut isolé du GPS : la position juste avant, proche dans le temps, est
  /// restée près du début du tronçon.
  static bool _saut(
    List<PointMarche> points,
    int debut,
    int fin,
    double distance,
  ) =>
      points[fin].heure.difference(points[fin - 1].heure) <= ecartDense &&
      _metres(points[debut], points[fin - 1]) < distance / 2;

  /// Position du milieu du tronçon entre ses deux bouts, et non collée à
  /// l'un d'eux (simple saut du GPS) ; vrai sans position intermédiaire.
  static bool _confirme(
    List<PointMarche> points,
    int debut,
    int fin,
    double distance,
  ) {
    final a = points[debut], b = points[fin];
    final milieu = a.heure.add(b.heure.difference(a.heure) ~/ 2);
    PointMarche? c;
    for (var i = debut + 1; i < fin; i++) {
      if (c == null ||
          points[i].heure.difference(milieu).abs() <
              c.heure.difference(milieu).abs()) {
        c = points[i];
      }
    }
    return c == null ||
        (_metres(a, c) >= distance / 4 && _metres(c, b) >= distance / 4);
  }

  /// Ajoute les intervalles de [debut] à [fin], les positions y montrant
  /// [distance] mètres ; vide : positions muettes, les intervalles sans
  /// vitesse du GPS sont laissés de côté.
  static void _troncon(
    List<SegmentMarche> s,
    List<PointMarche> points,
    int debut,
    int fin,
    double? distance, {
    required bool confirme,
  }) {
    double? gps(int i) {
      final a = points[i - 1], b = points[i];
      return b.heure.difference(a.heure) <= ecartDense
          ? b.vitesse ?? a.vitesse
          : null;
    }

    var metresGps = 0.0;
    var msGps = 0;
    for (var i = debut + 1; i <= fin; i++) {
      final v = gps(i);
      if (v == null) continue;
      final ms = points[i].heure.difference(points[i - 1].heure).inMilliseconds;
      metresGps += v * ms / 1000;
      msGps += ms;
    }
    final total = points[fin].heure.difference(points[debut].heure);
    final positions = distance == null
        ? null
        : distance * 1000 / total.inMilliseconds;
    final moyenneGps = msGps > 0 ? metresGps * 1000 / msGps : null;
    final contredit =
        confirme &&
        positions != null &&
        moyenneGps != null &&
        moyenneGps < positions / 2 &&
        positions - moyenneGps > FiltreVitesseRoute.contradictionEcart;
    for (var i = debut + 1; i <= fin; i++) {
      final a = points[i - 1], b = points[i];
      final v = (contredit ? null : gps(i)) ?? positions;
      if (v == null) continue;
      s.add(
        SegmentMarche(
          a.heure,
          b.heure,
          v * b.heure.difference(a.heure).inMilliseconds / 1000,
        ),
      );
    }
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
