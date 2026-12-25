# TODO-5.25 — Plus de bouton « Tout va bien » sur la sortie en cours

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-18
- **Dépend de** : aucune

## Références

[RG-SOR-04](../../02-regles-metier.md#rg-sor-04), [RG-SOR-05](../../02-regles-metier.md#rg-sor-05), [D-86](../../07-decisions.md#d-86).

## Objectif

Retirer le bouton jaune « Tout va bien » de l'écran de la sortie en cours, et rien d'autre.

## Critères d'acceptation

Le bouton n'est plus à l'écran ; la question de la veille et les réglages sont inchangés ; `flutter analyze` et `flutter test` sans erreur.

## Validation humaine attendue

Sur un téléphone (application 0.7.0), pendant une sortie : plus de bouton jaune, le reste de l'écran est à sa place.

## Compte rendu

2026-12-25, application 0.7.0 : bouton retiré de `screens/navigation_reel.dart` ; essai dans `instruments_widget_test.dart`. « Tout va bien » ne part plus que par la réponse à la question de la veille. Pas essayé sur un téléphone.
