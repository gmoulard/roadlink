# TODO-6.1 — Page de suivi (RG-WEB-01 à RG-WEB-03)

- **Section du TODO** : 6. Web
- **Lot** : LOT-7
- **Dépend de** : TODO-4.5

## Références

Citées dans le texte de l'action : RG-WEB-01, RG-WEB-03.

## Objectif

Page de suivi ([RG-WEB-01](../../02-regles-metier.md#rg-web-01) à [RG-WEB-03](../../02-regles-metier.md#rg-web-03)).

## Critères d'acceptation

lisible sur un petit téléphone, mise à jour seule, absente des moteurs de recherche.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».

### 2027-01-02

Code dans NautiLink, branche `claude/keen-turing-splpca`, commit `c797c90a` (serveur 0.24.0) : `server/web_sortie.go`, gabarits `sortie.html` et `sortie-fermee.html`, `static/sortie.css` et `static/sortie.js`. Pas encore sur `main`, donc pas en production ([D-25](../../07-decisions.md#d-25)).

- Le lien d'une sortie et sa page connectée ouvrent la page de Roadlink, en lecture seule pour tous, voyageur compris ; les navigations de NautiLink gardent la leur. Le contrôle d'accès existant est inchangé.
- Phrases de [RG-SOR-06](../../02-regles-metier.md#rg-sor-06), un état et un tracé par voyageur ([RG-GRP-03](../../02-regles-metier.md#rg-grp-03)), carte sans balisage marin, moments, logbook, explication de [RG-WEB-03](../../02-regles-metier.md#rg-web-03), cinq langues.
- Une sortie arrêtée sans réponse ne se dit jamais « arrivée ». Une ligne hors des heures d'une sortie corrigée garde son texte, sans son lieu.
- Rayon de « En pause » : 50 m en attendant la réponse à [Q-99](../../06-questions-ouvertes.md#q-99).

Critères constatés :

- lisible sur un petit téléphone : Chromium à 320 px de large, thèmes clair et sombre, français et allemand, sans défilement horizontal ;
- mise à jour seule : Chromium, note reçue et affichée sans recharger, lien coupé suivi d'effet ;
- absente des moteurs : en-tête `X-Robots-Tag` sur la page, ses mises à jour et ses refus, et balise `robots` (essais Go).

Essais Go avec PostgreSQL : accès (inconnu, sans compte, ami retiré, lien fermé, trois mois, corbeille), échappement du HTML, aucun mot de la mer, navigation inchangée. Non constaté : le fond OpenStreetMap réel (`tile.openstreetmap.org` refusé par le réseau de la session) et un vrai téléphone.

Reste : fusion sur `main` de NautiLink par l'utilisateur, puis un constat sur une vraie sortie.
