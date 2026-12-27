import 'dart:async';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' show LatLng;

import '../depot/depot.dart';
import '../l10n/app_localizations.dart';
import '../reel/filtre_vitesse.dart';
import '../reel/frequence_gps.dart';
import '../reel/point_destination.dart';
import '../reel/tuiles_prechargement.dart';
import '../reel/unite_vitesse.dart';
import '../theme.dart';
import 'dashboard.dart' show SeaMap;
import 'mode_nuit.dart';
import 'suivi_reel.dart' show MentionCarte, fondsEnCache;

/// Instrument « Carte » de la sortie en cours (RG-SOR-15, RG-SOR-17,
/// D-48 ; reprise de NL-RG-NAV-65, NL-D-421) : point bleu de la position
/// actuelle, trait rouge vers la direction suivie (route lissée « Réactif »)
/// qui sort de l'écran, carte sans recentrage automatique (« Recentrer », NL-D-442), trajet tracé
/// (NL-D-444, journal du GPS), nord en haut, zoom par
/// pincement, double toucher et boutons + et −, « Retour » en bas à droite.
/// Fond OpenStreetMap seul, sans balisage marin (RG-CAR-01).
class CarteCapScreen extends StatefulWidget {
  const CarteCapScreen({
    super.key,
    required this.positions,
    this.journal,
    this.retour = true,
    this.couverture,
    this.unite = UniteVitesse.kmh,
  });
  final SourcePosition positions;

  /// Faux dans « Instruments » : la flèche de la ligne du haut suffit.
  final bool retour;

  /// Adresse des dalles de couverture du réseau ; aucun bouton sans elle.
  final String? couverture;

  /// Unité de la distance au point de destination.
  final UniteVitesse unite;

  /// Mesures du GPS de la sortie en cours : trajet déjà fait, tracé sur la
  /// carte (RG-SOR-15) ; vide sans sortie.
  final List<MesureVitesse> Function()? journal;

  @override
  State<CarteCapScreen> createState() => _CarteCapScreenState();
}

class _CarteCapScreenState extends State<CarteCapScreen> {
  final _carte = MapController();
  final _filtre = FiltreVitesseRoute();
  StreamSubscription<MesureVitesse>? _abonnement;
  LatLng? _point;
  double? _cap;
  bool _prete = false;

  /// Couverture affichée ; masquée à l'ouverture.
  bool _couverture = false;

  void _actualiser() {
    if (mounted) setState(() {});
  }

  /// Pose au centre de la carte, ou retire, le point de destination.
  void _drapeau() {
    if (pointDestination.value != null) {
      pointDestination.value = null;
    } else if (_prete) {
      pointDestination.value = _carte.camera.center;
    }
  }

  @override
  void initState() {
    super.initState();
    pointDestination.addListener(_actualiser);
    modeNuit.addListener(_actualiser);
    ecransGpsRapides.value++; // RG-SOR-15, D-76
    _abonnement = widget.positions.mesuresVitesse().listen((m) {
      _filtre.ajouter(m);
      final la = m.latitude, lo = m.longitude;
      if (!mounted) return;
      setState(() {
        if (la != null && lo != null) _point = LatLng(la, lo);
        _cap = _filtre.valeurA(m.heure).routeDegres;
      });
      // NL-D-442 : la carte ne se recentre plus d'elle-même (« Recentrer »).
    });
  }

  @override
  void dispose() {
    pointDestination.removeListener(_actualiser);
    modeNuit.removeListener(_actualiser);
    unawaited(_abonnement?.cancel());
    ecransGpsRapides.value--;
    super.dispose();
  }

  /// Trajet de la sortie : positions du journal du GPS, puis la position du
  /// moment (RG-SOR-15, NL-D-444).
  List<LatLng> _trajet() => [
    for (final m in widget.journal?.call() ?? const <MesureVitesse>[])
      if (m.latitude != null && m.longitude != null)
        LatLng(m.latitude!, m.longitude!),
    ?_point,
  ];

  void _recentrer() {
    final p = _point;
    if (p != null && _prete) _carte.move(p, _carte.camera.zoom);
  }

  void _zoomer(double pas) {
    final c = _carte.camera;
    _carte.move(c.center, (c.zoom + pas).clamp(2, 18).toDouble());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = _point;
    final destination = pointDestination.value;
    final virgule = Localizations.localeOf(context).languageCode != 'en';
    return Scaffold(
      backgroundColor: fondDeCarte(),
      body: Stack(
        children: [
          if (p == null)
            Center(
              child: Text(
                l.mapWaitingPosition,
                key: const Key('carte-attente'),
                style: TextStyle(
                  color: modeNuit.value ? rougeNuit : Colors.black87,
                  fontSize: 18,
                ),
              ),
            )
          else
            FlutterMap(
              key: const Key('carte-cap'),
              mapController: _carte,
              options: MapOptions(
                initialCenter: p,
                initialZoom: 13,
                minZoom: 2,
                maxZoom: 18,
                backgroundColor: fondDeCarte(),
                onMapReady: () => _prete = true,
                onLongPress: (_, ou) => pointDestination.value = ou,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                ),
              ),
              children: [
                if (SeaMap.tilesEnabled) ...[
                  TileLayer(
                    urlTemplate: modeleFondCarte,
                    tileBuilder: tuileNuit,
                    tileProvider: fondsEnCache(),
                    userAgentPackageName: 'org.moulard.roadlink',
                  ),
                ],
                if (_couverture && widget.couverture != null)
                  TileLayer(
                    key: const Key('carte-couverture-calque'),
                    urlTemplate: widget.couverture,
                    userAgentPackageName: 'org.moulard.roadlink',
                  ),
                if (_trajet() case final t when t.length > 1)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: t,
                        strokeWidth: 3.5,
                        color: modeNuit.value ? rougeNuit : NlColors.ink,
                      ),
                    ],
                  ),
                _TraitCap(point: p, cap: _cap),
                if (destination != null)
                  PolylineLayer(
                    key: const Key('carte-destination-trait'),
                    polylines: [
                      Polyline(
                        points: [p, destination],
                        strokeWidth: 5,
                        color: _bleu,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: p,
                      width: 22,
                      height: 22,
                      child: Container(
                        key: const Key('carte-point'),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                      ),
                    ),
                    if (destination != null) ...[
                      Marker(
                        point: destination,
                        width: 48,
                        height: 48,
                        child: const _Drapeau(),
                      ),
                      Marker(
                        point: LatLng(
                          (p.latitude + destination.latitude) / 2,
                          (p.longitude + destination.longitude) / 2,
                        ),
                        width: 140,
                        height: 30,
                        child: IgnorePointer(
                          child: Center(
                            child: _Etiquette(() {
                              final c = capEtDistance(p, destination);
                              return etiquetteCapDistance(
                                c.cap,
                                c.milles,
                                widget.unite,
                                virgule: virgule,
                              );
                            }()),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                MentionCarte(nuit: modeNuit.value),
              ],
            ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (p != null) ...[
                      if (widget.couverture != null) ...[
                        FloatingActionButton.small(
                          key: const Key('carte-couverture'),
                          heroTag: 'carte-couverture',
                          tooltip: l.mapCoverage,
                          onPressed: () =>
                              setState(() => _couverture = !_couverture),
                          child: Icon(
                            _couverture
                                ? Icons.signal_cellular_alt
                                : Icons.signal_cellular_off,
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      FloatingActionButton.small(
                        key: const Key('carte-drapeau'),
                        heroTag: 'carte-drapeau',
                        tooltip: destination == null
                            ? l.mapPointAdd
                            : l.mapPointRemove,
                        onPressed: _drapeau,
                        child: Icon(
                          destination == null ? Icons.flag : Icons.close,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // NL-D-442 : recentrer à la demande sur la position.
                      FloatingActionButton.small(
                        key: const Key('carte-recentrer'),
                        heroTag: 'carte-recentrer',
                        tooltip: l.mapRecenter,
                        onPressed: _recentrer,
                        child: const Icon(Icons.my_location),
                      ),
                      const SizedBox(height: 8),
                      FloatingActionButton.small(
                        key: const Key('carte-plus'),
                        heroTag: 'carte-plus',
                        onPressed: () => _zoomer(1),
                        child: const Icon(Icons.add),
                      ),
                      const SizedBox(height: 8),
                      FloatingActionButton.small(
                        key: const Key('carte-moins'),
                        heroTag: 'carte-moins',
                        onPressed: () => _zoomer(-1),
                        child: const Icon(Icons.remove),
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (widget.retour)
                      FilledButton(
                        key: const Key('carte-retour'),
                        style: FilledButton.styleFrom(
                          backgroundColor: NlColors.accent,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(l.back),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Trait rouge de la direction suivie, calculé en coordonnées écran : depuis le point, assez
/// long pour sortir de l'écran à tout zoom ; rien sans cap (à l'arrêt).
class _TraitCap extends StatelessWidget {
  const _TraitCap({required this.point, required this.cap});
  final LatLng point;
  final double? cap;

  @override
  Widget build(BuildContext context) {
    final c = cap;
    if (c == null) return const SizedBox.shrink();
    final camera = MapCamera.of(context);
    final depart = camera.latLngToScreenOffset(point);
    return IgnorePointer(
      child: CustomPaint(
        key: const Key('carte-trait'),
        size: Size.infinite,
        painter: _Trait(depart, c),
      ),
    );
  }
}

class _Trait extends CustomPainter {
  _Trait(this.depart, this.cap);
  final Offset depart;
  final double cap;

  @override
  void paint(Canvas canvas, Size size) {
    final longueur = (size.width + size.height) * 2 + depart.distance;
    final a = cap * pi / 180;
    final fin = depart + Offset(sin(a), -cos(a)) * longueur;
    canvas.drawLine(
      depart,
      fin,
      Paint()
        ..color = Colors.red
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_Trait old) => old.depart != depart || old.cap != cap;
}

/// Bleu du trait, du drapeau et de l'étiquette.
const _bleu = Color(0xFF1565C0);

/// Drapeau du point : glissé, il déplace le point.
class _Drapeau extends StatelessWidget {
  const _Drapeau();

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    // Le doigt posé sur le drapeau n'est pas pour la carte (sinon elle
    // glisserait à sa place) : geste pris aussitôt, mouvements suivis.
    return RawGestureDetector(
      behavior: HitTestBehavior.opaque,
      gestures: {
        EagerGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
              EagerGestureRecognizer.new,
              (_) {},
            ),
      },
      child: Listener(
        key: const Key('carte-destination'),
        behavior: HitTestBehavior.opaque,
        onPointerMove: (e) {
          final p = pointDestination.value;
          if (p == null) return;
          pointDestination.value = camera.screenOffsetToLatLng(
            camera.latLngToScreenOffset(p) + e.delta,
          );
        },
        child: const Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 18,
              top: 0,
              child: Icon(Icons.flag, color: _bleu, size: 26),
            ),
            Icon(Icons.circle, color: _bleu, size: 14),
          ],
        ),
      ),
    );
  }
}

class _Etiquette extends StatelessWidget {
  const _Etiquette(this.texte);
  final String texte;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: _bleu,
      borderRadius: BorderRadius.circular(13),
    ),
    child: Text(
      texte,
      key: const Key('carte-destination-etiquette'),
      maxLines: 1,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
