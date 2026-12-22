# TODO-5.19 — « Couverture réseau » dans le menu ⋮ de l'accueil, vers la carte publique de l'Application web (RG-CAR-03, D-46)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-14
- **Dépend de** : aucune

## Références

Citées dans le texte de l'action : D-46, RG-CAR-03.

## Objectif

« Couverture réseau » dans le menu ⋮ de l'accueil, vers la carte publique de l'Application web ([RG-CAR-03](../../02-regles-metier.md#rg-car-03), [D-46](../../07-decisions.md#d-46)). Fait dans `app/lib/screens/home.dart` et les cinq fichiers `.arb`. Dépend de la page `/couverture` du serveur (NL-TODO-6.78).

## Critères d'acceptation

`flutter analyze` et `flutter test` verts ; l'entrée ouvre la carte sur un vrai téléphone.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
