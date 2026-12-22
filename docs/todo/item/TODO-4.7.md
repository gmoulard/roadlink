# TODO-4.7 — Altitude des points et dénivelé (ajout A9, RG-BOK-04)

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-7
- **Dépend de** : TODO-4.1

## Références

Citées dans le texte de l'action : D-53, RG-BOK-04.

## Objectif

Altitude des points et dénivelé (ajout A9, [RG-BOK-04](../../02-regles-metier.md#rg-bok-04)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait en partie dans la [PR n° 2](https://github.com/gmoulard/nautilink/pull/2), branche `fil-de-route-lot-4` : champ facultatif `altitudeMetres` de la position (migration 55), essai `TestAltitudePositions` passé. Reste : dénivelé, selon [D-53](../../07-decisions.md#d-53) ; partie altitude fusionnée dans main de NautiLink le 2026-12-17 (commit 40b911b).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
