# TODO-4.8 — Participants de comptes différents, auteur de chaque ligne (ajout A10, RG-GRP-01, RG-GRP-02)

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-10
- **Dépend de** : TODO-1.5, TODO-4.3

## Références

Citées dans le texte de l'action : D-25, RG-GRP-01, RG-GRP-02.

## Objectif

Participants de comptes différents, auteur de chaque ligne (ajout A10, [RG-GRP-01](../../02-regles-metier.md#rg-grp-01), [RG-GRP-02](../../02-regles-metier.md#rg-grp-02)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19), dépôt NautiLink, branche `claude/lot-10-serveur` (commit 9430906, pas dans main) : table `navigation_participants` et colonne `evenements.auteur_id` (migration, lignes retirées avec le compte) ; `GET`, `PUT`, `DELETE /v1/navigations/{id}/participants[/{utilisateurId}]` (le créateur ajoute un de ses amis pendant la sortie, retire, un participant se retire) ; un participant lit comme un ami et écrit notes, photos et positions, dont l'auteur est rendu (`auteurId`, `auteur`) ; chacun ne modifie ou ne retire que ses lignes (403 `ligne_d_un_autre`). Essai `TestAventureAPlusieurs` écrit, non joué (pas de PostgreSQL ici). Reste : jouer les essais, invitation d'un participant sans compte ou non ami (hors périmètre, à décider), fin pour tous seulement par le créateur (déjà le cas : `fin` réservée au navigateur), un tracé par participant côté carte et page, fusion dans main avec l'accord de l'utilisateur (D-25).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
