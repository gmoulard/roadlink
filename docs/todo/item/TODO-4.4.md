# TODO-4.4 — Pour une sortie : alerte après le délai sans position choisi au départ (D-38) et SOS avec un texte à terre, pas de météo en mer (ajouts A4 à A6) …

- **Section du TODO** : 4. Serveur commun (dépôt NautiLink)
- **Lot** : LOT-4
- **Dépend de** : TODO-4.1, TODO-1.3 pour le texte

## Références

Citées dans le texte de l'action : D-38, RG-SOS-03, RG-VEI-04, RG-VEI-05.

## Objectif

Pour une sortie : alerte après le délai sans position choisi au départ ([D-38](../../07-decisions.md#d-38)) et SOS avec un texte à terre, pas de météo en mer (ajouts A4 à A6, [RG-VEI-04](../../02-regles-metier.md#rg-vei-04), [RG-VEI-05](../../02-regles-metier.md#rg-vei-05), [RG-SOS-03](../../02-regles-metier.md#rg-sos-03)).

## Critères d'acceptation

le délai choisi au départ sans point prévient tous les amis, une seule fois, puis leur annonce la fin ; rien si la veille est coupée ; aucun mot marin dans les messages d'une sortie ; alerte de retard d'une navigation inchangée.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait dans NautiLink (2026-12-19), serveur 0.2.177, API 0.2.59, fusionné dans main (commit 7c8ea13) : `delaiSansPointMinutes` (15 à 720, par quart d'heure) et `veille` au démarrage d'une sortie, ignorés pour NautiLink ; alerte « AUCUNE POSITION » sans « PAN PAN PAN », avec « C'est fréquent dans une zone sans réseau. » ; SOS, e-mails et SMS d'une sortie avec le type de sortie, le téléphone et la conduite à tenir de [textes/conduite-apres-sos.md](../../textes/conduite-apres-sos.md) (cinq langues) ; pas de météo de départ ni d'arrivée pour une sortie ; essais `TestAlerteSortie` et `TestSosSortie` passés. Reste : l'application envoie le délai et la veille (TODO-5.4, TODO-5.13) ; titre des e-mails encore « Nautilink » (TODO-4.5) ; essai sur une vraie sortie.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
