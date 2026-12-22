# TODO-4.9 — Veille : alerte « ne répond pas » envoyée par le téléphone et sa fin, réglage de la veille, notification « Tout va bien » que l'ami peut couper (ajout A11) …

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-6
- **Dépend de** : TODO-4.3, TODO-4.4

## Références

Citées dans le texte de l'action : D-25, D-62, RG-SOR-05, RG-VEI-01, RG-VEI-03, RG-VEI-06.

## Objectif

Veille : alerte « ne répond pas » envoyée par le téléphone et sa fin, réglage de la veille, notification « Tout va bien » que l'ami peut couper (ajout A11, [RG-VEI-01](../../02-regles-metier.md#rg-vei-01), [RG-VEI-03](../../02-regles-metier.md#rg-vei-03), [RG-VEI-06](../../02-regles-metier.md#rg-vei-06), [RG-SOR-05](../../02-regles-metier.md#rg-sor-05)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19), dépôt NautiLink, branche `claude/blissful-gates-1hwwh8` (commit 6779eb6, pas dans main) : événement `ne_repond_pas` (sorties seulement) qui envoie à tous les amis « <voyageur> ne répond pas depuis <heure> » (e-mail, SMS, notification, cinq langues) ; fin d'alerte à ceux prévenus quand `tout_va_bien`, un point ou la fin de la sortie arrive ; réglage `veille` et notification « Tout va bien » (`push.toutVaBien`) existaient déjà. Essai `TestAlerteSansReponse` écrit, non joué (pas de PostgreSQL ici). Reste : jouer les essais avec PostgreSQL, fusion dans main avec l'accord de l'utilisateur (D-25), question [D-62](../../07-decisions.md#d-62) sur la levée par un simple point.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
