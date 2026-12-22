# TODO-5.22 — Reprendre une sortie de la liste et la redémarrer

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-16
- **Dépend de** : NL-TODO-22dec26-05:59-529 (dépôt NautiLink : même demande, serveur commun)

## Références

Même demande côté NautiLink : NL-TODO-22dec26-05:59-529 (le serveur est commun, [D-21](../../07-decisions.md#d-21)).

## Objectif

Depuis la liste des sorties, pouvoir reprendre une sortie (terminée ou interrompue) et la redémarrer, sans en créer une de zéro. Demande de l'utilisateur du 2026-12-22.

## Points à trancher (question ouverte côté NautiLink : NL-Q-22dec26-06:47-685, à suivre)

- La reprise continue-t-elle la même sortie ou en crée-t-elle une nouvelle qui reprend les réglages ?
- Quelles sorties sont reprenables (la dernière seulement, toutes) ?
- Effet sur le quota, l'heure de début, la durée et la distance, les amis et le lien public.
- Suivre la décision prise pour NautiLink ([RG-APP-06](../../02-regles-metier.md#rg-app-06)).

## Critères d'acceptation

`flutter analyze` et `flutter test` verts ; choix tracé en `D-nn` et écrit dans `02-regles-metier.md` ; sur un vrai téléphone, un bouton de reprise sur chaque sortie reprenable de la liste redémarre la sortie et les positions reprennent.

## Validation humaine attendue

Vide.

## Compte rendu

Fiche créée le 2026-12-22 sur demande de l'utilisateur ; rien de fait.
