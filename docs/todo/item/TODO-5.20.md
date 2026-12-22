# TODO-5.20 — Bouton « Carte » sur la sortie en cours, comme NautiLink (RG-SOR-15, D-48)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-14
- **Dépend de** : aucune

## Références

Citées dans le texte de l'action : D-48, D-74, D-76, Q-93, RG-CAR-07, RG-SOR-15.

## Objectif

Bouton « Carte » sur la sortie en cours, comme NautiLink ([RG-SOR-15](../../02-regles-metier.md#rg-sor-15), [D-48](../../07-decisions.md#d-48)). Demande de l'utilisateur du 2026-12-18. Fait : écran `app/lib/screens/carte_cap.dart` repris de NautiLink sans balisage marin, bouton dans `navigation_reel.dart`, textes des cinq langues, essai `app/test/carte_cap_test.dart`. Fait (2026-12-19, [D-74](../../07-decisions.md#d-74)) : bouton « Recentrer » et trajet de la carte (carte sans recentrage automatique, comme NL-D-442 et NL-D-444), trajet d'abord limité aux points reçus carte ouverte. Fait (2026-12-19, [D-76](../../07-decisions.md#d-76)) : trajet d'après le journal des positions du GPS (`journal_gps.dart`), mesures toutes les 5 s sur « Vitesse et cap » et « Carte », 5 min sinon (`frequence_gps.dart`), petite carte sans bouton et plein écran au toucher ([RG-CAR-07](../../02-regles-metier.md#rg-car-07)) ; écarts restants : [Q-93](../../06-questions-ouvertes.md#q-93).

## Critères d'acceptation

`flutter analyze` et `flutter test` verts ; sur un vrai téléphone, pendant une sortie, la carte montre la position et la direction suivie, et « Retour » ramène à la sortie.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
