# TODO-5.29 — Cartes en mode nuit

## Objectif

Demande de l'utilisateur du 2026-12-27 : « Utilise les tuiles de nuit dans les cartes lors du mode nuit », puis « Openstreetmap a des cartes de nuit ». Règle : [RG-VIT-08](../../02-regles-metier.md#rg-vit-08), décision [D-91](../../07-decisions.md#d-91).

## Critères d'acceptation

- [x] La nuit, les tuiles des cartes ouvertes depuis l'écran de la navigation ou de la sortie sont rougies sur fond noir ; le jour, rien ne change.
- [x] `flutter analyze` et `flutter test` sans erreur.

## Validation humaine attendue

- [ ] De nuit, sur un téléphone : la carte reste lisible (côtes, balisage, noms) et n'éblouit pas.

## Compte rendu

2026-12-27 : tuiles filtrées à l'affichage (`mode_nuit.dart`, `tuileNuit`). Essai automatique du filtre ; rendu non vu sur un téléphone.
