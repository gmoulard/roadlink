# TODO-5.26 — Reprendre une sortie de la liste et la redémarrer

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-19
- **Dépend de** : aucune

## Objectif

Depuis la liste des sorties, reprendre une sortie et la redémarrer sans la recréer (demande de l'utilisateur du 2026-12-22). Même demande que dans NautiLink, où elle est tranchée par NL-D-22dec26-07:05-412 (règle NL-RG-NAV-81, précisée par NL-D-22dec26-16:58-605 : nouvelle sortie avec les mêmes réglages).

## Critères d'acceptation

`flutter analyze` et `flutter test` verts ; choix tracé en `D-nn` et écrit dans `02-regles-metier.md` ; sur un vrai téléphone, la reprise d'une sortie terminée en démarre une nouvelle avec les mêmes réglages.

## Branche d'origine

Relevé le 2026-12-24 : demande notée dans `origin/claude/magical-gates-psukif` sous le numéro TODO-5.22, déjà pris dans la branche principale par une autre action ; renumérotée.

## Compte rendu

Fait le 2026-12-26, application 0.8.0 : bouton « Reprendre » dans le détail ([RG-SOR-18](../../02-regles-metier.md#rg-sor-18), [D-88](../../07-decisions.md#d-88)), deux essais ; `flutter analyze` et `flutter test` passés.

## Validation humaine attendue

Sur un vrai téléphone : ouvrir la dernière sortie terminée d'un type, toucher « Reprendre », constater le type et les amis préremplis, démarrer ; une nouvelle sortie commence et l'ancienne n'a pas changé. Confirmer le choix « dernière sortie de chaque type ».
