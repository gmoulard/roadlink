# TODO-5.22 — Reprendre une sortie de la liste et la redémarrer

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-16
- **Dépend de** : NL-TODO-22dec26-05:59-529 (dépôt NautiLink : même demande, serveur commun)

## Références

Même demande côté NautiLink : NL-TODO-22dec26-05:59-529 (le serveur est commun, [D-21](../../07-decisions.md#d-21)).

## Objectif

Depuis la liste des sorties, pouvoir reprendre une sortie (terminée ou interrompue) et la redémarrer, sans en créer une de zéro. Demande de l'utilisateur du 2026-12-22.

## Décision

Tranchée le 2026-12-22 côté NautiLink : NL-D-22dec26-07:05-412, règle NL-RG-NAV-77 (nouvelle sortie qui reprend les réglages ; sorties terminées seulement, pas la corbeille ; plus de notion de quota). À appliquer aux sorties ([RG-APP-06](../../02-regles-metier.md#rg-app-06)).

## Critères d'acceptation

`flutter analyze` et `flutter test` verts ; choix tracé en `D-nn` et écrit dans `02-regles-metier.md` ; sur un vrai téléphone, un bouton de reprise sur chaque sortie reprenable de la liste redémarre la sortie et les positions reprennent.

## Validation humaine attendue

Vide.

## Compte rendu

Fiche créée le 2026-12-22 sur demande de l'utilisateur ; rien de fait.
