# TODO-5.24 — « Instruments » : carte et vitesse

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-17
- **Dépend de** : aucune

## Références

[RG-SOR-17](../../02-regles-metier.md#rg-sor-17), [RG-VIT-09](../../02-regles-metier.md#rg-vit-09) à [RG-VIT-11](../../02-regles-metier.md#rg-vit-11), [D-84](../../07-decisions.md#d-84), [maquette](../../maquettes/instruments.png).

## Objectif

Remplacer « Carte » par « Instruments » sur la sortie en cours, avec la carte de NautiLink et un instrument « Vitesse ».

## Critères d'acceptation

Les règles citées sont suivies ; `flutter analyze` et `flutter test` sans erreur.

## Validation humaine attendue

Sur un téléphone (application 0.6.0), pendant une marche avec une pause : aiguilles et moyennes plausibles, pause grisée, zoom du graphe à deux doigts, carte (drapeau, couverture), lisibilité en mode nuit et en paysage.

## Compte rendu

2026-12-25, application 0.6.0 : `screens/instruments.dart`, `screens/instrument_vitesse.dart`, `reel/vitesse_marche.dart`, carte complétée. `flutter analyze` sans problème, `flutter test` vert (dont `instruments_test.dart` et `instruments_widget_test.dart`). Pas essayé sur un téléphone.

2026-12-25, application 0.6.1 ([D-85](../../07-decisions.md#d-85)) : un point par seconde sur « Instruments ». À vérifier sur téléphone : cadence réelle, batterie sur une heure.

2026-12-25, relecture, application 0.7.1 : la mesure par seconde continuait application hors de l'écran ; la fermeture du flux GPS pouvait retarder de 5 minutes le journal de la sortie suivante. Corrigé, avec essais.
