# TODO-4.2 — Types de sortie (ajout A2, RG-TYP-01 à RG-TYP-06) : création, ordre du dernier utilisé, retrait sans perte des sorties

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-4
- **Dépend de** : TODO-4.1

## Références

Citées dans le texte de l'action : RG-TYP-01, RG-TYP-06.

## Objectif

Types de sortie (ajout A2, [RG-TYP-01](../../02-regles-metier.md#rg-typ-01) à [RG-TYP-06](../../02-regles-metier.md#rg-typ-06)) : création, ordre du dernier utilisé, retrait sans perte des sorties.

## Critères d'acceptation

« moto » ajouté sur un téléphone apparaît en premier sur un autre ; « Moto » et « moto » ne font qu'un type ; un type retiré garde ses sorties.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait dans NautiLink, branche `fil-de-route/lot-4` (commit a2e7654) : type = bateau `fil_de_route` sans fiche, sans doublon (majuscules, accents, espaces), liste du dernier créé ou utilisé au plus ancien, retrait par `masque`, suppression refusée s'il a des sorties ; essai `TestTypesDeSortie` passé. Repris avec main dans la [PR n° 2](https://github.com/gmoulard/nautilink/pull/2), branche `fil-de-route-lot-4` (conflits avec la polaire résolus, migrations renumérotées 53 et 54). Fusionné dans main de NautiLink le 2026-12-17 (commit 40b911b), avec l'accord de l'utilisateur.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
