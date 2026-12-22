# TODO-4.10 — Alerte d'une sortie renseignée (RG-VEI-05, NL-RG-NOT-11) : paragraphe « Réseau mobile » avec les mots de Roadlink, après la phrase générale …

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-13
- **Dépend de** : TODO-4.4, NL-TODO-4.59

## Références

Citées dans le texte de l'action : RG-SOS-03, RG-VEI-05.

## Objectif

Alerte d'une sortie renseignée ([RG-VEI-05](../../02-regles-metier.md#rg-vei-05), NL-RG-NOT-11) : paragraphe « Réseau mobile » avec les mots de Roadlink, après la phrase générale, phrase de la notification, ligne de l'e-mail SOS, en cinq langues ; lien vers la page de suivi avec la couche « Couverture ».

## Critères d'acceptation

aucun mot marin dans le paragraphe ; scénario TS-VEI-06 ; conduite à tenir de [RG-SOS-03](../../02-regles-metier.md#rg-sos-03) inchangée ; alerte de retard de NautiLink inchangée ; essais Go de chaque niveau de couverture.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19), serveur de NautiLink, branche `claude/lot-25-serveur` (ajout compatible, non fusionné) : le paragraphe « Réseau mobile » de l'e-mail de retard d'une sortie dit « Internet (points) » et renvoie à la « conduite à tenir » ; la phrase de la notification et la ligne de l'e-mail SOS existaient déjà (NL-TODO-4.59). Reste : essai à terre des cinq langues avec un vrai envoi (TODO-2.6, NL-TODO-2.86) et fusion de la branche du serveur avec l'accord de l'utilisateur ; le lien vers la page de suivi avec la couche « Couverture » attend la page de suivi (TODO-6.4).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
