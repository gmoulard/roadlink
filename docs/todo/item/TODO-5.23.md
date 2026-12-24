# TODO-5.23 — Photos prises dans l'application enregistrées dans la galerie

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-16
- **Dépend de** : aucune

## Références

[RG-APP-11](../../02-regles-metier.md#rg-app-11), [D-83](../../07-decisions.md#d-83).

## Objectif

Demande de l'utilisateur du 2026-12-24 : les photos prises dans les applications sont enregistrées dans la galerie du téléphone.

## Critères d'acceptation

Une photo prise par « Photo » est dans la sortie et dans la galerie ; autorisation refusée : dans la sortie seulement ; `flutter analyze` et `flutter test` sans erreur.

## Validation humaine attendue

Sur Android et iPhone (application 0.5.0) : prendre une photo pendant une sortie et la retrouver dans la galerie ; refuser l'autorisation et vérifier que la photo est quand même dans la sortie.

## Compte rendu

2026-12-24, application 0.5.0 : paquet `gal`, `app/lib/reel/galerie.dart`, autorisations Android et iPhone. `flutter analyze` sans problème, `flutter test` vert (dont `test/galerie_test.dart`). Pas essayé sur un téléphone.
