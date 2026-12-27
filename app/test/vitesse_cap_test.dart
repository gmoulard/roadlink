import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roadlink/depot/depot.dart';
import 'package:roadlink/l10n/app_localizations.dart';
import 'package:roadlink/reel/filtre_vitesse.dart';
import 'package:roadlink/reel/unite_vitesse.dart';
import 'package:roadlink/screens/vitesse_cap.dart';
import 'package:roadlink/screens/vitesse_cap_dessins.dart';
import 'package:roadlink/theme.dart' show rougeNuit;

import 'faux_serveur.dart';

/// Écran « Vitesse & cap » (NL-RG-NAV-44, NL-D-319) et son filtre (NL-D-320, NL-D-326).
void main() {
  final t0 = DateTime(2026, 12, 13, 10);
  MesureVitesse m(
    int seconde,
    double v,
    double cap, {
    double? precision,
    double? precisionVitesse,
    double? latitude,
    double? longitude,
  }) => MesureVitesse(
    heure: t0.add(Duration(seconds: seconde)),
    metresParSeconde: v,
    degres: cap,
    precisionMetres: precision,
    precisionVitesse: precisionVitesse,
    latitude: latitude,
    longitude: longitude,
  );

  group('vitesse et route telles que le GPS les donne (RG-VIT-09)', () {
    test('dernière mesure, sans lissage ni tri', () {
      final f = FiltreVitesseRoute()..ajouter(m(0, 3, 90));
      // Saut brutal, position imprécise, incertitude élevée : repris.
      f.ajouter(m(1, 9, 200, precision: 80, precisionVitesse: 3));
      expect(f.valeur.vitesseNoeuds, closeTo(9 * 3600 / 1852, 0.001));
      expect(f.valeur.routeDegres, 200);
    });

    test('jamais de vitesse tirée des positions', () {
      final f = FiltreVitesseRoute();
      f.ajouter(m(0, 0.1, 90, latitude: 47, longitude: -3));
      f.ajouter(m(10, 0.1, 90, latitude: 47.001, longitude: -3));
      expect(f.valeur.vitesseNoeuds, closeTo(0.194, 0.001));
      expect(f.source, SourceVitesse.gps);
    });

    test('mesure sans vitesse ou plus ancienne ignorée ; cap inconnu', () {
      final f = FiltreVitesseRoute()..ajouter(m(5, 3, 45));
      f.ajouter(m(6, -1, -1));
      f.ajouter(m(4, 8, 10));
      expect(f.valeur.routeDegres, 45);
      f.ajouter(m(7, 0, 0));
      expect(f.valeur.vitesseNoeuds, 0);
      expect(f.valeur.routeDegres, isNull);
    });

    test('sans mesure depuis 15 s, plus rien n\'est affiché', () {
      final f = FiltreVitesseRoute()..ajouter(m(0, 3, 45));
      VitesseRoute a(int s) => f.valeurA(t0.add(Duration(seconds: s)));
      expect(a(10).vitesseNoeuds, isNotNull);
      expect(a(20).vitesseNoeuds, isNull);
    });
  });

  testWidgets('valeurs en direct, mode nuit et retour aux messages', (
    tester,
  ) async {
    final gps = FauxGps();
    final allume = <bool>[];
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => VitesseCapScreen(
                      positions: gps,
                      ecranAllume: (a) async => allume.add(a),
                    ),
                  ),
                ),
                child: const Text('messages'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('messages'));
    await tester.pumpAndSettle();

    // Écran gardé allumé à l'ouverture.
    expect(allume, [true]);

    // Sans valeur du GPS : tirets.
    expect(find.text('—'), findsNWidgets(2));
    expect(find.text('Vitesse'), findsOneWidget);
    expect(find.text('Route'), findsOneWidget);
    expect(find.text('nœuds'), findsOneWidget);
    // Graphe derrière la vitesse, boussole autour de la route (NL-D-333).
    expect(find.byType(GrapheVitesse), findsOneWidget);
    expect(find.byType(Boussole), findsOneWidget);

    // 3,21 m/s ≈ 6,24 nœuds.
    gps.vitesses.add(
      MesureVitesse(heure: DateTime.now(), metresParSeconde: 3.21, degres: 7),
    );
    // Une image pour recevoir la mesure du flux, une pour l'afficher.
    await tester.pump();
    await tester.pump();
    expect(find.text('6,2'), findsOneWidget);
    expect(find.text('007'), findsOneWidget);
    final routes = tester.widget<Boussole>(find.byType(Boussole)).routes;
    expect(routes, hasLength(1));
    expect(routes.single.$1, closeTo(7, 0.001));

    // Petites barres du GPS et de la vitesse pondérée, et leur légende
    // (NL-D-368).
    final barres = tester
        .widget<GrapheVitesse>(find.byType(GrapheVitesse))
        .barres;
    expect(barres, hasLength(2));
    final barreGps = barres.singleWhere((b) => b.gps);
    final barreVitesse = barres.singleWhere((b) => !b.gps);
    expect(barreGps.noeuds, closeTo(6.24, 0.01));
    expect(barreVitesse.longueur, barreGps.longueur * 2);
    expect(find.text('GPS 6,2'), findsOneWidget);
    expect(find.text('Vitesse 6,2'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('6,2')).style?.fontWeight,
      FontWeight.bold,
    );

    // Pleine page au toucher, retour aux deux en touchant de nouveau
    // (NL-D-368).
    await tester.tap(find.byKey(const Key('moitie-vitesse')));
    await tester.pump();
    expect(find.byType(GrapheVitesse), findsOneWidget);
    expect(find.byType(Boussole), findsNothing);
    await tester.tap(find.byKey(const Key('moitie-vitesse')));
    await tester.pump();
    expect(find.byType(GrapheRoute), findsNothing);
    await tester.tap(find.byKey(const Key('moitie-route')));
    await tester.pump();
    expect(find.byType(GrapheVitesse), findsNothing);
    expect(find.byType(GrapheRoute), findsOneWidget);
    expect(find.text('Cap des 10 dernières minutes'), findsOneWidget);
    expect(tester.widget<Boussole>(find.byType(Boussole)).transparente, isTrue);
    await tester.tap(find.byKey(const Key('moitie-route')));
    await tester.pump();
    expect(find.byType(GrapheVitesse), findsOneWidget);
    expect(find.byType(Boussole), findsOneWidget);

    // Mode nuit : fond noir, chiffres rouges ; puis retour au mode jour.
    await tester.tap(find.byKey(const Key('mode-nuit')));
    await tester.pump();
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold).last).backgroundColor,
      Colors.black,
    );
    expect(tester.widget<Text>(find.text('6,2')).style?.color, rougeNuit);
    expect(tester.widget<Text>(find.text('007')).style?.color, rougeNuit);
    // Chiffres fins, moins de lumière (NL-D-368).
    for (final t in ['6,2', '007']) {
      expect(
        tester.widget<Text>(find.text(t)).style?.fontWeight,
        FontWeight.w300,
      );
    }
    // Aucun blanc ni fond clair en mode nuit (NL-D-328) : boutons noirs ou
    // rouges.
    for (final cle in ['retour-messages']) {
      final bouton = find.descendant(
        of: find.byKey(Key(cle)),
        matching: find.byType(Material),
      );
      expect(tester.widget<Material>(bouton.first).color, Colors.black);
    }
    await tester.tap(find.byKey(const Key('mode-nuit')));
    await tester.pump();
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold).last).backgroundColor,
      isNot(Colors.black),
    );

    await tester.tap(find.text('Retour aux messages'));
    await tester.pumpAndSettle();
    expect(find.text('messages'), findsOneWidget);
    expect(find.byType(VitesseCapScreen), findsNothing);
    // Mise en veille rendue au système en quittant l'écran.
    expect(allume, [true, false]);
  });

  testWidgets('unité choisie : chiffre, légende et graphe (NL-RG-NAV-47)', (
    tester,
  ) async {
    final gps = FauxGps();
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: VitesseCapScreen(
          positions: gps,
          unite: UniteVitesse.kmh,
          ecranAllume: (_) async {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    gps.vitesses.add(
      MesureVitesse(heure: DateTime.now(), metresParSeconde: 3, degres: 90),
    );
    await tester.pump();
    await tester.pump();
    // 3 m/s = 10,8 km/h.
    expect(find.text('10,8'), findsOneWidget);
    expect(find.text('GPS 10,8'), findsOneWidget);
    expect(find.text('km/h'), findsOneWidget);
    expect(find.text('nœuds'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  test('unités de vitesse : conversions et valeur gardée (NL-RG-NAV-47, km/h par défaut : RG-VIT-07)', () {
    expect(UniteVitesse.kmh.depuisNoeuds(10), closeTo(18.52, 0.001));
    expect(UniteVitesse.ms.depuisNoeuds(10), closeTo(5.144, 0.001));
    expect(UniteVitesse.mph.depuisNoeuds(10), closeTo(11.508, 0.001));
    for (final u in UniteVitesse.values) {
      expect(UniteVitesse.depuisCode(u.code), u);
    }
    expect(UniteVitesse.depuisCode(null), UniteVitesse.kmh);
    expect(UniteVitesse.depuisCode('inconnu'), UniteVitesse.kmh);
  });
}
