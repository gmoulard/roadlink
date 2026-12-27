import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../depot/depot.dart';
import '../l10n/app_localizations.dart';
import '../reel/filtre_vitesse.dart';
import '../reel/unite_vitesse.dart';
import '../reel/vitesse_marche.dart';
import '../theme.dart';
import 'mode_nuit.dart';

/// Couleurs des trois aiguilles, de leur légende et du graphe.
class _Couleurs {
  _Couleurs(bool nuit)
    : instantanee = nuit ? rougeNuit : NlColors.filJaune,
      moyenne = nuit ? rougeNuit.withValues(alpha: .4) : NlColors.versant,
      sansPauses = nuit ? rougeNuit.withValues(alpha: .7) : NlColors.foret,
      encre = nuit ? rougeNuit : NlColors.encre,
      fond = nuit ? Colors.black : Colors.white,
      cadre = nuit ? rougeNuit : NlColors.vertSapin,
      pause = nuit ? rougeNuit.withValues(alpha: .15) : NlColors.lichen;
  final Color instantanee, moyenne, sansPauses, encre, fond, cadre, pause;
}

/// Instrument « Vitesse de marche » (RG-VIT-09 à RG-VIT-11) : cadran rond de
/// 0 à la vitesse maximale plus 10 %, aiguilles de la vitesse instantanée, de
/// la moyenne et de la moyenne sans les pauses, et dessous l'historique.
class InstrumentVitesse extends StatefulWidget {
  const InstrumentVitesse({
    super.key,
    required this.positions,
    required this.points,
    required this.unite,
    this.horloge = DateTime.now,
  });

  final SourcePosition positions;

  /// Points de la sortie en cours, relus à chaque affichage.
  final List<PointMarche> Function() points;
  final UniteVitesse unite;
  final DateTime Function() horloge;

  @override
  State<InstrumentVitesse> createState() => _InstrumentVitesseState();
}

class _InstrumentVitesseState extends State<InstrumentVitesse> {
  final _filtre = FiltreVitesseRoute();
  StreamSubscription<MesureVitesse>? _abonnement;
  Timer? _rythme;

  /// Dernière mesure reçue, retenue ou non : incertitudes affichées.
  MesureVitesse? _recue;

  /// Partie de la sortie affichée par le graphe, de 0 (départ) à 1
  /// (maintenant) : toute la sortie tant que le doigt n'a rien réglé.
  double _de = 0, _a = 1;
  double _deAvant = 0, _aAvant = 1, _foyer = 0;

  void _debutGeste(ScaleStartDetails d, double largeur) {
    _deAvant = _de;
    _aAvant = _a;
    _foyer = _part(d.localFocalPoint.dx, largeur);
  }

  /// Pincer resserre la durée autour des doigts, glisser la déplace.
  void _geste(ScaleUpdateDetails d, double largeur) {
    final avant = _aAvant - _deAvant;
    final echelle = d.horizontalScale > 0 ? d.horizontalScale : 1.0;
    // Au plus 50 fois plus près que la sortie entière.
    final etendue = (avant / echelle).clamp(.02, 1.0);
    final sous = _deAvant + _foyer * avant;
    final de = (sous - _part(d.localFocalPoint.dx, largeur) * etendue).clamp(
      0.0,
      1 - etendue,
    );
    setState(() {
      _de = de;
      _a = de + etendue;
    });
  }

  static double _part(double x, double largeur) =>
      ((x - _Historique.gauche) / (largeur - _Historique.gauche - 4)).clamp(
        0.0,
        1.0,
      );

  @override
  void initState() {
    super.initState();
    _abonnement = widget.positions.mesuresVitesse().listen((m) {
      _recue = m;
      _filtre.ajouter(m);
      if (mounted) setState(() {});
    });
    // GPS perdu : l'aiguille instantanée retombe.
    _rythme = Timer.periodic(const Duration(seconds: 5), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    unawaited(_abonnement?.cancel());
    _rythme?.cancel();
    super.dispose();
  }

  /// Vitesse en m/s dans l'unité choisie.
  double _u(double mps) => widget.unite.depuisNoeuds(mps * 3600 / 1852);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = _Couleurs(modeNuit.value);
    final noeuds = _filtre.valeurA(widget.horloge()).vitesseNoeuds;
    final inst = noeuds == null ? null : widget.unite.depuisNoeuds(noeuds);
    final bilan = BilanMarche(widget.points());
    final moyenne = bilan.moyenne == null ? null : _u(bilan.moyenne!);
    final mouvement = bilan.moyenneSansPauses == null
        ? null
        : _u(bilan.moyenneSansPauses!);
    final max = math.max(_u(bilan.max), inst ?? 0);
    final echelle = echelleCadran(max, _u(5 / 3.6));
    final virgule = Localizations.localeOf(context).languageCode != 'en';
    String n(double? v) {
      if (v == null) return '–';
      final t = v.toStringAsFixed(1);
      return virgule ? t.replaceAll('.', ',') : t;
    }

    // Diagnostic (RG-VIT-09) : la dernière mesure reçue, même écartée, et la
    // source de la vitesse instantanée affichée.
    var recue = _recue;
    if (recue != null &&
        widget.horloge().difference(recue.heure) >
            FiltreVitesseRoute.delaiPeremption) {
      recue = null;
    }
    String incertitude(double? x, int decimales) {
      if (x == null) return '–';
      final t = x.toStringAsFixed(decimales);
      return virgule ? t.replaceAll('.', ',') : t;
    }

    final source = noeuds == null
        ? '–'
        : switch (_filtre.source) {
            SourceVitesse.gps => 'GPS',
            SourceVitesse.positions => l.walkSourcePositions,
            null => '–',
          };

    final unite = widget.unite.nom(l.knotsUnit);
    Widget valeur(
      String cle,
      Color couleur,
      String nom,
      double? v,
      String d,
    ) => Expanded(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        color: c.fond,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              Container(width: 34, height: 7, color: couleur),
              FittedBox(
                child: Text(
                  nom,
                  style: TextStyle(color: c.encre, fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                n(v),
                key: Key(cle),
                style: TextStyle(
                  color: c.encre,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              FittedBox(
                child: Text(d, style: TextStyle(color: c.encre, fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    );

    final cadran = AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        key: const Key('marche-cadran'),
        painter: _Cadran(
          couleurs: c,
          fin: echelle.fin,
          pas: echelle.pas,
          max: max,
          maxTexte: 'max ${n(max)}',
          instantanee: inst,
          moyenne: moyenne,
          sansPauses: mouvement,
          texte: n(inst),
          unite: unite,
        ),
      ),
    );
    final details = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            valeur(
              'marche-instantanee',
              c.instantanee,
              l.walkInstant,
              inst,
              l.walkNow,
            ),
            valeur(
              'marche-moyenne',
              c.moyenne,
              l.walkAverage,
              moyenne,
              l.walkWithPauses,
            ),
            valeur(
              'marche-sans-pauses',
              c.sansPauses,
              l.walkMoving,
              mouvement,
              l.walkInMotion,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          l.walkHistory,
          style: TextStyle(color: c.encre, fontWeight: FontWeight.w700),
        ),
        SizedBox(
          height: 170,
          width: double.infinity,
          child: LayoutBuilder(
            builder: (context, t) => GestureDetector(
              key: const Key('marche-historique'),
              behavior: HitTestBehavior.opaque,
              onScaleStart: (d) => _debutGeste(d, t.maxWidth),
              onScaleUpdate: (d) => _geste(d, t.maxWidth),
              onDoubleTap: () => setState(() {
                _de = 0;
                _a = 1;
              }),
              child: CustomPaint(
                painter: _Historique(
                  couleurs: c,
                  segments: bilan.segments,
                  de: _de,
                  a: _a,
                  fin: echelle.fin,
                  pas: echelle.pas,
                  vitesse: _u,
                  moyenne: moyenne,
                  sansPauses: mouvement,
                  pause: l.walkPause,
                ),
              ),
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            l.walkDiagnostic(
              incertitude(recue?.precisionMetres, 0),
              incertitude(recue?.precisionVitesse, 1),
              source,
            ),
            key: const Key('marche-diagnostic'),
            style: TextStyle(color: c.encre, fontSize: 12),
          ),
        ),
        Text(
          l.walkHistoryHelp,
          textAlign: TextAlign.center,
          style: TextStyle(color: c.encre, fontSize: 12),
        ),
        Text(
          l.walkPausesTotal(bilan.pauses.inMinutes),
          key: const Key('marche-pauses'),
          style: TextStyle(color: c.encre),
        ),
      ],
    );
    return LayoutBuilder(
      builder: (context, t) => SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: t.maxWidth > t.maxHeight
            ? Row(
                children: [
                  SizedBox(width: t.maxHeight - 24, child: cadran),
                  const SizedBox(width: 12),
                  Expanded(child: details),
                ],
              )
            : Column(
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: t.maxHeight * .5),
                    child: cadran,
                  ),
                  const SizedBox(height: 12),
                  details,
                ],
              ),
      ),
    );
  }
}

void _ecrire(
  Canvas canvas,
  String texte,
  Offset centre,
  double taille,
  Color couleur, {
  FontWeight graisse = FontWeight.w400,
}) {
  final p = TextPainter(
    text: TextSpan(
      text: texte,
      style: TextStyle(
        fontFamily: 'Figtree',
        fontSize: taille,
        color: couleur,
        fontWeight: graisse,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();
  p.paint(canvas, centre - Offset(p.width / 2, p.height / 2));
}

class _Cadran extends CustomPainter {
  _Cadran({
    required this.couleurs,
    required this.fin,
    required this.pas,
    required this.max,
    required this.maxTexte,
    required this.instantanee,
    required this.moyenne,
    required this.sansPauses,
    required this.texte,
    required this.unite,
  });

  final _Couleurs couleurs;
  final double fin, pas, max;
  final double? instantanee, moyenne, sansPauses;
  final String maxTexte, texte, unite;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2 - 4;
    final o = size.center(Offset.zero);
    // 270° de course, de en bas à gauche à en bas à droite.
    double angle(double v) =>
        (-135 + 270 * (v / fin).clamp(0, 1)) * math.pi / 180;
    Offset p(double v, double rayon) {
      final a = angle(v);
      return o + Offset(math.sin(a), -math.cos(a)) * (rayon * r);
    }

    canvas.drawCircle(o, r, Paint()..color = couleurs.fond);
    canvas.drawCircle(
      o,
      r,
      Paint()
        ..color = couleurs.cadre
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * .045,
    );
    final trait = Paint()..color = couleurs.encre;
    for (var v = 0.0; v <= fin; v += pas / 2) {
      final grand = (v / pas - (v / pas).round()).abs() < 1e-6;
      canvas.drawLine(
        p(v, .92),
        p(v, grand ? .82 : .87),
        trait..strokeWidth = grand ? 3 : 1.5,
      );
      if (grand) {
        _ecrire(
          canvas,
          '${v.round()}',
          p(v, .70),
          r * .12,
          couleurs.encre,
          graisse: FontWeight.w800,
        );
      }
    }
    canvas.drawCircle(p(max, .955), r * .03, Paint()..color = couleurs.encre);
    _ecrire(canvas, maxTexte, o + Offset(0, r * .28), r * .08, couleurs.encre);
    _ecrire(
      canvas,
      texte,
      o + Offset(0, r * .55),
      r * .26,
      couleurs.encre,
      graisse: FontWeight.w800,
    );
    _ecrire(canvas, unite, o + Offset(0, r * .76), r * .09, couleurs.encre);
    void aiguille(double? v, double long, double large, Color couleur) {
      // Toujours trois aiguilles : à zéro tant qu'il n'y a pas de mesure.
      final a = angle(v ?? 0);
      final axe = Offset(math.sin(a), -math.cos(a));
      final cote = Offset(-axe.dy, axe.dx) * (large * r);
      final pointe = o + axe * (long * r);
      final queue = o - axe * (.09 * r);
      final forme = Path()
        ..addPolygon([queue + cote, pointe, queue - cote], true);
      canvas.drawPath(forme, Paint()..color = couleur);
      canvas.drawPath(
        forme,
        Paint()
          ..color = couleurs.encre
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
    }

    aiguille(moyenne, .62, .045, couleurs.moyenne);
    aiguille(sansPauses, .76, .04, couleurs.sansPauses);
    aiguille(instantanee, .87, .05, couleurs.instantanee);
    canvas.drawCircle(o, r * .08, Paint()..color = couleurs.cadre);
  }

  @override
  bool shouldRepaint(_Cadran old) => true;
}

/// Segments voisins (même état de pause) réunis jusqu'à durer [finesse].
List<SegmentMarche> regrouper(List<SegmentMarche> segments, Duration finesse) {
  final r = <SegmentMarche>[];
  for (final s in segments) {
    final d = r.isEmpty ? null : r.last;
    if (d != null && d.pause == s.pause && d.duree < finesse) {
      r.last = SegmentMarche(
        d.debut,
        s.fin,
        d.metres + s.metres,
        pause: d.pause,
      );
    } else {
      r.add(s);
    }
  }
  return r;
}

class _Historique extends CustomPainter {
  _Historique({
    required this.couleurs,
    required this.segments,
    required this.de,
    required this.a,
    required this.fin,
    required this.pas,
    required this.vitesse,
    required this.moyenne,
    required this.sansPauses,
    required this.pause,
  });

  final _Couleurs couleurs;
  final List<SegmentMarche> segments;
  final double de, a, fin, pas;
  final double Function(double) vitesse;
  final double? moyenne, sansPauses;
  final String pause;

  /// Place des nombres à gauche de la courbe.
  static const gauche = 26.0;

  @override
  void paint(Canvas canvas, Size size) {
    const bas = 18.0;
    final l = size.width - gauche - 4, h = size.height - bas - 6;
    double y(double v) => 6 + h * (1 - (v / fin).clamp(0, 1));
    final grille = Paint()..color = couleurs.moyenne;
    for (var v = 0.0; v <= fin; v += pas) {
      canvas.drawLine(Offset(gauche, y(v)), Offset(gauche + l, y(v)), grille);
      _ecrire(canvas, '${v.round()}', Offset(12, y(v)), 11, couleurs.encre);
    }
    if (segments.isEmpty) return;
    final debut = segments.first.debut;
    final total = segments.last.fin.difference(debut).inMilliseconds;
    double x(DateTime t) =>
        gauche +
        l * (t.difference(debut).inMilliseconds / total - de) / (a - de);
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(gauche, 0, gauche + l, size.height - bas));

    // Un point par seconde : regroupés à la finesse de l'écran, le détail
    // revient en zoomant.
    final traits = regrouper(
      segments,
      Duration(milliseconds: (total * (a - de) / l * 3).round()),
    );
    final courbe = Path();
    for (final (i, s) in traits.indexed) {
      if (s.pause) {
        canvas.drawRect(
          Rect.fromLTRB(x(s.debut), 6, x(s.fin), 6 + h),
          Paint()..color = couleurs.pause,
        );
        if (x(s.fin) - x(s.debut) > 36) {
          _ecrire(
            canvas,
            pause,
            Offset((x(s.debut) + x(s.fin)) / 2, 14),
            11,
            couleurs.encre,
          );
        }
      }
      final niveau = y(vitesse(s.mps));
      i == 0
          ? courbe.moveTo(x(s.debut), niveau)
          : courbe.lineTo(x(s.debut), niveau);
      courbe.lineTo(x(s.fin), niveau);
    }
    void tracer(Color couleur, double epaisseur) => canvas.drawPath(
      courbe,
      Paint()
        ..color = couleur
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = epaisseur,
    );
    tracer(couleurs.encre, 4);
    tracer(couleurs.instantanee, 2);
    canvas.restore();
    void pointilles(double? v, Color couleur, double plein, double vide) {
      if (v == null) return;
      final p = Paint()
        ..color = couleur
        ..strokeWidth = 2.5;
      for (var a = gauche; a < gauche + l; a += plein + vide) {
        canvas.drawLine(
          Offset(a, y(v)),
          Offset(math.min(a + plein, gauche + l), y(v)),
          p,
        );
      }
    }

    pointilles(moyenne, couleurs.moyenne, 3, 4);
    pointilles(sansPauses, couleurs.sansPauses, 9, 5);
    String duree(Duration d) =>
        '${d.inHours} h ${(d.inMinutes % 60).toString().padLeft(2, '0')}';
    for (final (part, ou) in [
      (0.0, gauche + 12),
      (.5, gauche + l / 2),
      (1.0, gauche + l - 16),
    ]) {
      _ecrire(
        canvas,
        duree(Duration(milliseconds: (total * (de + (a - de) * part)).round())),
        Offset(ou, size.height - 7),
        11,
        couleurs.encre,
      );
    }
  }

  @override
  bool shouldRepaint(_Historique old) => true;
}
