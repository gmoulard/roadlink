# TODO-4.6 — Réglages par application : paquet Android, identifiant iPhone, produit payant, notifications (ajout A8, RG-ECO-02)

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-8
- **Dépend de** : TODO-4.1, TODO-1.4

## Références

Citées dans le texte de l'action : D-51, RG-ECO-02.

## Objectif

Réglages par application : paquet Android, identifiant iPhone, produit payant, notifications (ajout A8, [RG-ECO-02](../../02-regles-metier.md#rg-eco-02)).

## Critères d'acceptation

un achat d'essai fait dans une application ouvre l'abonnement dans l'autre.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19), NautiLink branche `claude/blissful-gates-1hwwh8` (commit 1f8f0bf), pas dans main : champ facultatif `application` (`nautilink` par défaut, `fil_de_route`) des demandes `/v1/abonnement/google-play` et `/v1/abonnement/app-store`, qui choisit le produit, le paquet Android et l'identifiant iPhone vérifiés (`NAUTILINK_ROADLINK_PRODUIT`, `_GOOGLE_PLAY_PAQUET`, `_APPLE_BUNDLE`, par défaut `roadlink_abonnement_10_ans` et `org.moulard.roadlink`) ; application inconnue : 422 ; l'abonnement reste rattaché au compte ; essai `TestAchatsParApplication` passé avec PostgreSQL. Reste : notifications push par application (le jeton d'appareil n'a pas d'application ; sujet APNs unique) ; essai d'achat croisé sur de vrais magasins ; D-51 (conditions Apple et Google).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
