import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:roadlink/depot/depot.dart' show MesureVitesse;
import 'package:roadlink/main.dart';
import 'package:roadlink/reel/base_locale.dart';
import 'package:roadlink/reel/stockage_session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'faux_serveur.dart';
import 'reel_widget_test.dart' show reveal, setPhone;

/// Écrans de navigation de la vraie application (NL-TODO-5.2 à NL-TODO-5.6).
void main() {
  late FauxServeur serveur;
  late FauxGps gps;
  late FauxMedias medias;
  late FauxSms sms;

  setUp(() {
    sms = FauxSms();
    SharedPreferences.setMockInitialValues({
      // Téléphone qui a déjà porté un compte : écran de connexion (NL-RG-CPT-18).
      'roadlink.compteEmail': 'ancien@exemple.fr',
    });
    serveur = FauxServeur()..navigationEnCours = false;
    gps = FauxGps(positionEssai());
    medias = FauxMedias();
  });

  /// Quelques images, sans attendre la fin : l'écran de navigation a des chronomètres.
  Future<void> attendre(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> toucher(WidgetTester tester, String texte) async {
    final f = find.text(texte).hitTestable();
    if (f.evaluate().isEmpty) await reveal(tester, find.text(texte));
    await tester.tap(find.text(texte).hitTestable().first);
    await attendre(tester);
  }

  /// « Début de navigation », avec l'explication de
  /// l'autorisation d'envoi de SMS, redemandée tant qu'elle manque (NL-RG-AND-02),
  /// laissée pour plus tard.
  Future<void> demarrer(WidgetTester tester) async {
    await toucher(tester, 'Début de la sortie');
    if (find.text('Envoi de SMS').evaluate().isNotEmpty) {
      await toucher(tester, 'Plus tard');
    }
  }

  Future<void> connecter(
    WidgetTester tester, {
    String plateforme = 'android',
    DateTime Function()? horloge,
  }) async {
    setPhone(tester);
    final session = await tester.runAsync(StockageSession.ouvrir);
    await tester.pumpWidget(
      RoadlinkApp(
        depot: serveur.depot(
          session!,
          BaseMemoire(),
          positions: gps,
          horloge: horloge,
          medias: medias,
          // Pas de SMS sur iPhone (NL-RG-IOS-02).
          sms: plateforme == 'ios' ? null : sms,
          plateforme: plateforme,
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('login-email')),
      'marin@example.org',
    );
    await tester.enterText(
      find.byKey(const Key('login-password')),
      'secret123',
    );
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
  }

  testWidgets('« Instruments » : carte puis « Vitesse » (RG-SOR-17)', (
    tester,
  ) async {
    await connecter(tester);
    await toucher(tester, 'Partir');
    await demarrer(tester);
    await toucher(tester, 'OK');
    // D-86 : plus de bouton « Tout va bien » sur la sortie en cours.
    expect(find.byKey(const Key('tout-va-bien')), findsNothing);
    expect(find.text('Tout va bien'), findsNothing);
    await toucher(tester, 'Instruments');
    expect(find.byKey(const Key('instrument-carte')), findsOneWidget);
    expect(find.byKey(const Key('carte-retour')), findsNothing);
    await tester.tap(find.byKey(const Key('instrument-suivant')));
    await attendre(tester);
    expect(find.text('Vitesse'), findsOneWidget);
    expect(find.byKey(const Key('marche-cadran')), findsOneWidget);
    expect(find.byKey(const Key('marche-historique')), findsOneWidget);
    // Ligne de diagnostic sous l'historique (RG-VIT-09) : l'incertitude et la
    // source de la mesure.
    String diagnostic() =>
        tester.widget<Text>(find.byKey(const Key('marche-diagnostic'))).data!;
    expect(diagnostic(), contains('Source : –'));
    gps.vitesses.add(
      MesureVitesse(
        heure: DateTime.now(),
        metresParSeconde: 1.2,
        degres: 90,
        precisionMetres: 8,
        precisionVitesse: 0.9,
      ),
    );
    await attendre(tester);
    expect(diagnostic(), contains('position ± 8 m, vitesse ± 0,9 m/s'));
    expect(diagnostic(), contains('Source : GPS'));
    // Pincer et toucher deux fois ne changent pas d'instrument.
    final g = find.byKey(const Key('marche-historique'));
    await tester.drag(g, const Offset(80, 0));
    await attendre(tester);
    expect(find.text('Vitesse'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const Key('instruments-retour')));
    await attendre(tester);
    expect(find.byKey(const Key('instruments-ouvrir')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
