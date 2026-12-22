# TODO-4.3 — Événement « Tout va bien » (ajout A3, RG-SOR-05) et phrase du signe de vie (RG-SOR-06)

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-4
- **Dépend de** : TODO-4.1, TODO-1.2

## Références

Citées dans le texte de l'action : RG-PRM-01, RG-SOR-05, RG-SOR-06.

## Objectif

Événement « Tout va bien » (ajout A3, [RG-SOR-05](../../02-regles-metier.md#rg-sor-05)) et phrase du signe de vie (RG-SOR-06).

## Critères d'acceptation

chaque situation du tableau de [RG-SOR-06](../../02-regles-metier.md#rg-sor-06) donne sa phrase, avec la bonne heure.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait dans NautiLink (2026-12-17), branche locale `roadlink-lot-4` (commit acd201c), pas encore poussée ni fusionnée : événement `tout_va_bien` réservé aux sorties (422 dans une navigation), notification push aux amis sans e-mail, désactivable (`push.toutVaBien`, migration 56), OpenAPI à jour ; essai `TestToutVaBien` et `go test` passés. Constaté le 2026-12-19 : l'événement `tout_va_bien` et `push.toutVaBien` sont dans main de NautiLink (`server/navigations.go`, `openapi.yaml`). Constaté le 2026-12-19 : côté serveur, rien d'autre à ajouter : le SMS « Tout va bien » est envoyé par le téléphone (comme les SMS de NautiLink, NL-RG-PAR-15), le serveur ne compose aucune phrase de RG-SOR-06 (aucune dans `server/`, `openapi.yaml`). Reste, côté application : SMS si activé (RG-PRM-01, TODO-5.6, TODO-5.13) ; phrases de RG-SOR-06 dans l'application et la page de suivi (TODO-5.5, TODO-6.x).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
