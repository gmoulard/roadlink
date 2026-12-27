# TODO-5.30 — Vitesse et route du GPS sans lissage

## Objectif

Demande de l'utilisateur du 2026-12-27 : « Pour les calculs de vitesse et de route, enlève les amortisseurs et affiche des données brutes des GPS ». Règle : [RG-VIT-09](../../02-regles-metier.md#rg-vit-09), décision [D-92](../../07-decisions.md#d-92).

## Critères d'acceptation

- [x] Vitesse et route en direct : la dernière mesure du GPS, sans lissage, tri ni calcul d'après les positions.
- [x] `flutter analyze` et `flutter test` sans erreur.

## Validation humaine attendue

- [ ] En navigation ou en sortie : comparer avec une référence (SailFree, compteur), sur plusieurs téléphones.

## Compte rendu

2026-12-27 : filtre remplacé par la dernière mesure (`filtre_vitesse.dart`). Non essayé sur téléphone ; un GPS qui donne une vitesse fausse l'affiche fausse.
