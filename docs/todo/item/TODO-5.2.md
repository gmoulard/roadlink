# TODO-5.2 — Retrait de ce qui ne vaut pas à terre (RG-APP-07) : météo, Windy, balisage, mémo, « PAN - Incident », chef de bord, personnes à bord, fiche bateau, destination …

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-3
- **Dépend de** : TODO-5.1

## Références

Citées dans le texte de l'action : RG-APP-07.

## Objectif

Retrait de ce qui ne vaut pas à terre ([RG-APP-07](../../02-regles-metier.md#rg-app-07)) : météo, Windy, balisage, mémo, « PAN - Incident », chef de bord, personnes à bord, fiche bateau, destination, sponsor, mode démonstration.

## Critères d'acceptation

aucun mot marin dans les textes affichés, dans les cinq langues ; un essai le vérifie.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-17) : météo (boutons, réglage, SMS du début, pages), Windy, balisage marin des cartes, mémo en mer, sponsor, vagues du pied de page. Fait aussi : « PAN - Incident » (bouton, fenêtre et essais) ; l'application construite est toujours la vraie (plus de `FILDEROUTE_MODE` ni de variante « démo » Android). Fait aussi : textes affichés des cinq langues passés au vocabulaire du glossaire (sortie, aventure, voyageur, logbook, « Partir », « Je suis rentré ») et essai `app/test/mots_marins_test.dart`, qui échoue sur un mot marin hors de sa liste d'attente. Fait aussi : chef de bord et personnes à bord retirés des écrans, du SMS SOS et des textes (l'API reçoit toujours 1 personne). Fait aussi : destination retirée des écrans (départ, paramètres de la sortie, détail, suivi, récapitulatif, logbook), du SMS de début et des textes ; l'API n'en reçoit plus. Fait aussi : mode démonstration retiré du code (dépôt de démonstration, écrans, données d'exemple, bandeau, textes des cinq langues) et de ses essais ; l'application exige le vrai dépôt. Reste : fiche bateau (écran « Bateaux » retiré avec TODO-5.4, accord de l'utilisateur du 2026-12-17 ; le bateau reste dans l'API commune comme type de sortie), mots marins des autres textes. Textes encore marins listés dans l'essai : fiche bateau (ici) ; avertissement (TODO-1.3) ; milles et nœuds (TODO-5.11) ; image de fond (TODO-5.3).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
