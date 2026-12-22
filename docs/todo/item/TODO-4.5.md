# TODO-4.5 — Marque par application : e-mails, notifications, SMS et pages Web aux couleurs et au vocabulaire de Roadlink, en cinq langues (ajout A7, RG-APP-04) …

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-7
- **Dépend de** : TODO-4.1

## Références

Citées dans le texte de l'action : RG-APP-04, RG-WEB-02.

## Objectif

Marque par application : e-mails, notifications, SMS et pages Web aux couleurs et au vocabulaire de Roadlink, en cinq langues (ajout A7, [RG-APP-04](../../02-regles-metier.md#rg-app-04), [RG-WEB-02](../../02-regles-metier.md#rg-web-02)).

## Critères d'acceptation

aucun message d'une sortie ne contient « NautiLink », « navigation » ou « bateau » ; ceux d'une navigation sont inchangés.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait en partie (2026-12-19), dépôt NautiLink, branche `claude/blissful-gates-1hwwh8` (commit 6779eb6, `marqueSortie` dans `server/mail_html.go`, essai `TestMarqueSortie`) : e-mails SOS, position du SOS, alerte de retard et « ne répond pas », fin d'alerte et leurs copies d'une sortie : titre « Roadlink … », nom en tête et en pied, bouton « Voir la sortie dans Roadlink », cinq langues pour le lien. Reste : logo de l'e-mail (encore celui de NautiLink), couleurs, e-mails du journal de bord de la trace (`trace.go`) et des invitations, notifications, pages Web (TODO-6.1) ; essai sur une vraie sortie.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
