# TODO-5.15 — Partir à plusieurs (RG-GRP-01, RG-GRP-02)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-10
- **Dépend de** : TODO-3.3, TODO-4.8

## Références

Citées dans le texte de l'action : RG-GRP-01, RG-GRP-02.

## Objectif

Partir à plusieurs ([RG-GRP-01](../../02-regles-metier.md#rg-grp-01), [RG-GRP-02](../../02-regles-metier.md#rg-grp-02)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : écran « Partir à plusieurs » (`partir_a_plusieurs.dart`), ouvert par un bouton de la sortie en cours (le serveur n'ajoute un participant qu'une fois la sortie démarrée) : liste des participants, ajout parmi les amis qui ont un compte, retrait par le créateur, « Quitter » pour un participant ; prénom de l'auteur sur chaque ligne de la page de suivi (`EvenementSuivi.auteur`) ; textes dans les cinq langues. Utilise l'API de la branche NautiLink `claude/lot-10-serveur` (TODO-4.8, pas dans main). Reste : bouton « Partir à plusieurs » sur l'écran de départ (maquette : invitation avant le départ, à décider avec le serveur), invitation d'un ami sans compte, écran « Rejoindre l'aventure » pour l'invité (notification, lien), écriture des notes et positions d'un participant depuis son téléphone et un tracé par participant sur la carte, essais sur de vrais téléphones. Analyse sans erreur ; trois essais déjà en échec avant ce lot (`navigation_reel_test` veille, `navigation_reel_widget_test` SOS, `mots_marins_test` « de » corrigé).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
