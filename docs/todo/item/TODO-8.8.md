# TODO-8.8 — Connexion par Google et par Apple sur Android

- **Section du TODO** : 8. Essais et publication
- **Lot** : LOT-15
- **Dépend de** : TODO-8.1

## Objectif

Connexion par Google et par Apple sur Android. Demande de l'utilisateur du 2026-12-18 : « les connexions SSO Google et Android ne marchent pas ». Cause constatée dans le journal du build 73 (commit `3016e69`) : variables `ROADLINK_GOOGLE_SERVEUR` et `ROADLINK_APPLE_SERVICE` absentes (boutons désactivés, `app/README.md`) et APK signé avec une clé de débogage, différente à chaque build.

## Critères d'acceptation

sur un APK reconstruit, connexion par Google puis par Apple réussie sur Android, compte retrouvé dans NautiLink.

## Notes de l'ancien format

- Reste à faire par l'utilisateur : clé de signature propre à Roadlink et ses quatre secrets `ANDROID_KEY*` ; identifiant OAuth Android pour `org.moulard.roadlink` avec l'empreinte SHA-1 de cette clé, dans le même projet Google Cloud que l'identifiant Web du serveur ; variables `ROADLINK_GOOGLE_SERVEUR` (identifiant Web accepté par le serveur de NautiLink) et `ROADLINK_APPLE_SERVICE` ([publication-stores.md](../../etudes/publication-stores.md)).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
