# TODO-5.21 — Bloc chronomètre de la sortie en cours au même format que celui de l'écran de navigation de NautiLink (NL-RG-NAV-10, NL-D-229, NL-D-400, NL-D-402) : temps écoulé depuis le départ, distance, météo

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-5
- **Dépend de** : TODO-5.5 ; météo de terre selon [D-52](../../07-decisions.md#d-52) ; [!] débloquée : température et pluie relevées par le serveur ([D-64](../../07-decisions.md#d-64))

## Références

Citées dans le texte de l'action : D-52, D-64, RG-SOR-16.

## Objectif

Bloc chronomètre de la sortie en cours au même format que celui de l'écran de navigation de NautiLink (NL-RG-NAV-10, NL-D-229, NL-D-400, NL-D-402) : temps écoulé depuis le départ, distance, météo. Demande de l'utilisateur du 2026-12-18.

## Critères d'acceptation

même disposition, mêmes polices et mêmes tailles que le bloc de NautiLink ; temps et distance mis à jour pendant la sortie ; météo de terre (température, vent en km/h, pluie, D-52) ; `flutter analyze` et `flutter test` verts ; constaté sur un vrai téléphone.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : `Chronos` au format de NautiLink, temps écoulé sans zéros non significatifs et distance en km, à la même taille (28), sans intitulé ; ancienne ligne « Distance parcourue … milles » retirée. Reste : météo de terre (D-52) : température et pluie absentes du serveur, question [D-64](../../07-decisions.md#d-64) ; essai sur un vrai téléphone.
- Fait (2026-12-19) : ligne « Vent … km/h · … °C · Pluie … mm/h » sous le chronomètre, lue de `vent` et `meteoTerre` du journal et de `derniereMeteoTerre` de la sortie (RG-SOR-16, D-64), gardée sur le téléphone, cinq langues ; essai `meteo_terre_test.dart`. Reste : essai sur une vraie sortie.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
