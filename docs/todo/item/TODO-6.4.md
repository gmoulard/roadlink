# TODO-6.4 — Page de suivi : ligne de couverture sous « Pas de réseau » (RG-SOR-06, D-36) …

- **Section du TODO** : 6. Web
- **Lot** : LOT-13
- **Dépend de** : TODO-6.1, NL-TODO-6.61. À demander pendant la réalisation : ligne quand l'opérateur est inconnu

## Références

Citées dans le texte de l'action : D-36, RG-SOR-06.

## Objectif

Page de suivi : ligne de couverture sous « Pas de réseau » ([RG-SOR-06](../../02-regles-metier.md#rg-sor-06), [D-36](../../07-decisions.md#d-36)), couche « Couverture » de l'opérateur du voyageur sur la carte, légende, source, lien vers « Mon réseau mobile ».

## Critères d'acceptation

scénario TS-SOR-09 ; lisible sur un petit téléphone ; aux couleurs de Roadlink ; textes dans les cinq langues.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».

### 2027-01-02

Code dans NautiLink, branche `claude/keen-turing-splpca`, commit `06be4b83` (serveur 0.27.0). Pas encore sur `main`, donc pas en production ([D-25](../../07-decisions.md#d-25)).

- Ligne sous « Pas de réseau », d'après la couverture Internet au dernier point, pour le voyageur qui a fait partir la sortie.
- Bouton « Couverture <opérateur> » sous la carte : couche en hachures, légende, source avec le trimestre, lien vers « Mon réseau mobile » ; la couche reste après une mise à jour seule.
- Opérateur inconnu, ou autre voyageur d'une sortie à plusieurs : ni ligne ni couche, en attendant la réponse à [Q-101](../../06-questions-ouvertes.md#q-101).

Critères constatés :

- TS-SOR-09 : essai Go `TestCouvertureSortie` (bonne, limitée, absente, hors des cartes, opérateur inconnu, serveur sans cartes) ;
- petit téléphone et couleurs de Roadlink : Chromium à 320 px, clair en français et sombre en allemand ;
- cinq langues : textes écrits ; page vue en français et en allemand seulement.

Essais faits avec des cartes inventées : les vraies cartes de l'Arcep n'ont pas été essayées ici. Reste : fusion sur `main` de NautiLink par l'utilisateur, puis un constat sur une vraie sortie.
