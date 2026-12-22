# TODO-8.1 — Construction de l'APK et de l'IPA par GitHub, envoi à TestFlight

- **Section du TODO** : 8. Essais et publication
- **Lot** : LOT-9
- **Dépend de** : TODO-5.8

## Objectif

Construction de l'APK et de l'IPA par GitHub, envoi à TestFlight.

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-17) : workflows `AppAndroidAPK.yml` et `AppIphoneIPA.yml`, scripts de release (sur le modèle de NautiLink) ; le build n'a pas été vérifié avant son premier passage. Signature et envoi à TestFlight par secrets optionnels, sautés s'ils manquent.
- Vérifié (2026-12-19, sans build) : les deux workflows sont du YAML valide, leurs scripts (`publier-release.sh`, `release-necessaire.sh`) existent, l'identifiant `org.moulard.roadlink` est le même dans Android, iOS et le workflow IPA ; `flutter analyze` sans problème, `flutter test` au vert après deux correctifs d'essais. Le premier passage réel sur GitHub reste à constater.
- Constaté (2026-12-20) : l'application « Roadlink » (`org.moulard.roadlink`) existe en brouillon dans la Google Play Console ; version 0.3.1 (163) publiée en test interne, importée à la main, aucun testeur désigné ; secret `GOOGLE_PLAY_COMPTE_SERVICE` absent.
- Reste à faire par l'utilisateur : fiche « Roadlink Aventures » créée dans App Store Connect le 2026-12-20 ; secrets et variables à créer, listés dans [publication-stores.md](../../etudes/publication-stores.md).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
