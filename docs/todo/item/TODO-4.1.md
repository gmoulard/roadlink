# TODO-4.1 — Champ `application` sur la navigation, le bateau et l'appareil, et filtre sur les listes (ajout A1, RG-APP-04, RG-APP-05)

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-4
- **Dépend de** : aucune. Contenu des listes : [RG-APP-08](../../02-regles-metier.md#rg-app-08)

## Références

Citées dans le texte de l'action : RG-APP-04, RG-APP-05, RG-APP-08.

## Objectif

Champ `application` sur la navigation, le bateau et l'appareil, et filtre sur les listes (ajout A1, [RG-APP-04](../../02-regles-metier.md#rg-app-04), [RG-APP-05](../../02-regles-metier.md#rg-app-05)).

## Critères d'acceptation

sans le champ, réponses identiques à celles d'avant ; une sortie créée par Roadlink n'apparaît pas dans une application NautiLink déjà installée.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait dans NautiLink, branche `fil-de-route/lot-4` (commit 2e7b57c) : colonne `application` (migration 47), champ facultatif absent des réponses de NautiLink, filtre `?application=` sur `GET /v1/bateaux` et `GET /v1/navigations`, essai `TestApplicationFilDeRoute` passé. Repris avec main dans la [PR n° 2](https://github.com/gmoulard/nautilink/pull/2), branche `fil-de-route-lot-4` (conflits avec la polaire résolus, migrations renumérotées 53 et 54). Fusionné dans main de NautiLink le 2026-12-17 (commit 40b911b), avec l'accord de l'utilisateur.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
