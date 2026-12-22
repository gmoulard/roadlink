# TODO-5.17 — Couverture dans l'application (D-36) : « Réseau de mon téléphone » dans « Paramètres » (NL-RG-PRM-10, repris de NL-TODO-5.94) …

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-13
- **Dépend de** : TODO-5.5, NL-TODO-5.94, NL-TODO-5.95, NL-TODO-5.96. À demander pendant la réalisation : rappel du 112 quand l'opérateur est inconnu

## Références

Citées dans le texte de l'action : D-36, Q-87, RG-CAR-02, RG-SOS-04.

## Objectif

Couverture dans l'application ([D-36](../../07-decisions.md#d-36)) : « Réseau de mon téléphone » dans « Paramètres » (NL-RG-PRM-10, repris de NL-TODO-5.94), bouton « Couverture » sur la carte de la sortie en cours avec la couverture gardée autour du départ, affichée sans réseau sur le fond uni ([RG-CAR-02](../../02-regles-metier.md#rg-car-02)), points arrivés en retard en pointillé dans le logbook (NL-RG-NAV-58, NL-RG-NAV-59), rappel du 112 dans « Que faire maintenant » ([RG-SOS-04](../../02-regles-metier.md#rg-sos-04)), réglage « Contribuer à la carte des trous de réseau » et cases « Réseau souvent absent » (NL-RG-PRM-11, NL-RG-NAV-60, repris de NL-TODO-5.96) ([étude § 2.3](../../etudes/couverture-reseau.md#23-application)).

## Critères d'acceptation

scénario TS-SOS-05 ; couche affichée en mode avion après un départ avec réseau ; mention « Source : Arcep, Mon réseau mobile, <trimestre> » visible ; essayé sur une vraie sortie dans une zone mal couverte.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : « Réseau de mon téléphone » (Orange, SFR, Bouygues Telecom, Free, « Je ne sais pas », envoyé au serveur avec le téléphone) et « Contribuer à la carte des trous de réseau » dans « Paramètres » ; bouton « Couverture » des cartes (désactivé par défaut, couche de l'opérateur, Orange si inconnu, case « Réseau souvent absent », source) ; tracé en pointillé des points arrivés en retard ; rappel du 112 dans « Que faire maintenant » (Q-87), textes en cinq langues. Reste : couverture gardée sur le téléphone autour du départ et affichage sans réseau sur fond uni (la couche ne vient aujourd'hui que du réseau), opérateur lu sur la carte SIM (Android), réseaux d'outre-mer, bouton « Couverture » sur la carte de la sortie en cours (cette carte n'existe pas encore dans l'écran en cours), essais à terre (TODO-2.6, NL-TODO-2.86).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
