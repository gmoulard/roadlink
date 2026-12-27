# TODO-5.28 — Vitesse instantanée et route rejetées sur certains Android

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-22
- **Dépend de** : aucune
- **Bloqué par** : rien (tranché, [D-89](../../07-decisions.md#d-89), [D-90](../../07-decisions.md#d-90))

## Objectif

NautiLink corrige un défaut : en navigation, le filtre de vitesse rejette les mesures du GPS sur plusieurs Android. Roadlink a le même filtre. La correction, d'abord demandée pour NautiLink seul, l'est aussi pour Roadlink depuis le 2026-12-27.

## Constats avant correction (lecture du code, 2026-12-27, aucun essai sur téléphone)

- `app/lib/reel/filtre_vitesse.dart` : une mesure dont l'incertitude de vitesse dépasse 0,5 m/s (`precisionMaxVitesse`) est écartée en entier, et le calcul de secours par les positions n'est pas fait. Cause probable du défaut, non confirmée.
- Ce filtre sert à l'aiguille instantanée de « Vitesse » (`instrument_vitesse.dart`, [RG-VIT-09](../../02-regles-metier.md#rg-vit-09)) et au trait de direction de « Carte » (`carte_cap.dart`, [RG-SOR-15](../../02-regles-metier.md#rg-sor-15)). Sans mesure retenue depuis 15 s : aiguille à zéro, pas de trait.
- `app/lib/reel/vitesse_marche.dart` (moyennes, maximum, historique, [RG-VIT-10](../../02-regles-metier.md#rg-vit-10)) : seuil différent, 1 m/s ; au-delà, seule la vitesse du GPS est ignorée et la distance vient des positions.
- Autre cas relevé par NautiLink : un téléphone Redmi donne une vitesse fausse avec de bonnes positions. Ici, une vitesse fausse annoncée avec moins de 1 m/s d'incertitude fausserait aussi les moyennes et le maximum.

## Critères d'acceptation

- [x] Vitesse et direction tirées des positions dans les cas de [RG-VIT-09](../../02-regles-metier.md#rg-vit-09) (essais automatiques).
- [x] Ligne « Incertitude … · Source » sous l'historique de « Vitesse ».
- [ ] Sur un téléphone Android touché, en mouvement, « Vitesse » affiche une vitesse instantanée et « Carte » le trait de direction.
- [x] Moyennes, maximum, historique et pauses corrigés de même, sans distance à l'arrêt ([RG-VIT-10](../../02-regles-metier.md#rg-vit-10) ; essais automatiques : vitesse fausse à vélo et à pied, marche lente, arrêt bruité).
- [x] `flutter analyze` et `flutter test` sans erreur.

## Seuils de NautiLink à 4 km/h (1,1 m/s)

- 15 m : parcourus en 14 s avec des positions à 7 m près ou mieux ; à 10 m près il en faut 20 (18 s), à 15 m près 30 (27 s) ; au-delà d'environ 16 m, les positions ne disent rien. La vitesse n'apparaît donc qu'après ce délai quand le GPS est peu fiable, et aussi à chaque réouverture de « Vitesse ».
- « Aucun déplacement en 30 s » : moins de 15 m, soit moins de 1,8 km/h : une marche très lente (montée raide) est montrée à zéro quand le GPS est peu fiable.
- Écart de 1 m/s : presque sans effet à pied ; ramené à 0,5 m/s ([D-90](../../07-decisions.md#d-90), choix de Claude).

## Compte rendu

2026-12-27, application 0.9.0 : filtre, ligne de diagnostic et écoute continue repris de NautiLink (`filtre_vitesse.dart`, `flux_gps.dart`, `gps.dart`, `instrument_vitesse.dart`). Essais automatiques passés ; `gps.dart` (le GPS réel) n'est couvert par aucun. Rien essayé sur téléphone ; cause du défaut non prouvée. `vitesse_marche.dart` inchangé. Pas de passage par l'agent `testAndDoc`.

2026-12-27, application 0.9.1 ([D-90](../../07-decisions.md#d-90)) : `vitesse_marche.dart` calcule la distance par tronçons ; écart de contradiction à 0,5 m/s. Limites : distance des positions comptée en ligne droite par tronçon ; sans GPS fiable, la fin de la sortie n'est comptée qu'une fois le tronçon fermé, et un arrêt d'une à deux minutes peut ne pas être vu comme une pause. Essayé sur des données fabriquées seulement.

## Validation humaine attendue

- Sur un Android touché, en marchant et à vélo : « Vitesse » donne une vitesse instantanée, « Carte » le trait de direction ; relever la ligne sous l'historique. Comparer distance et moyennes à une distance connue ; à l'arrêt quelques minutes, la distance ne bouge pas et la pause apparaît.
- Pendant une sortie, « Instruments » ouvert, verrouiller le téléphone (Android et iPhone) 20 minutes : les points de 5 minutes continuent (le flux du GPS est rouvert à ce moment-là), la notification Android reste ; déverrouiller : mesures de nouveau chaque seconde.
- Terminer la sortie, puis en démarrer une autre : les positions repartent.
