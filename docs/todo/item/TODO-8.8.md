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

## Fait (2026-12-22)

Constats faits dans GitHub, Google Cloud et la Play Console, avec l'utilisateur :

- [x] Secrets GitHub `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD` et `ANDROID_KEY_ALIAS` créés le 2026-12-18 ; `ANDROID_KEY_PASSWORD` absent, sans conséquence (le build reprend le mot de passe du fichier, `app/android/app/build.gradle.kts`).
- [x] Variables du dépôt `ROADLINK_GOOGLE_SERVEUR` (identifiant Web du projet Google Cloud « NautiLink ») et `ROADLINK_APPLE_SERVICE` (`org.moulard.nautilink.web`) définies.
- [x] Client OAuth Android « RoadLink Android » (2026-12-18) : package `org.moulard.roadlink`, SHA-1 `EB:35:5A:A6:34:C5:64:3F:73:05:18:41:AA:01:8F:6F:04:9A:AA:15`, celui de l'APK de la release `app-v0.3.1-164` (lu dans son bloc de signature). Couvre l'APK installé directement.
- [x] Client OAuth Android « RoadLink Android (Google Play) » créé le 2026-12-22 : même package, SHA-1 `E7:9B:0C:1D:F1:49:FF:DB:C5:94:39:78:9D:DD:6D:E4:58:68:40:B9`, clé de signature d'application de Google Play (son SHA-256 `71:57:BE:D3:…` est celui de la Play Console). Couvre l'application installée depuis Google Play.

## Reste

- [ ] Essai de la connexion par Google, puis par Apple, sur un téléphone Android, avec l'APK de la release `app-v0.3.1-164` et avec la version installée depuis Google Play (critère d'acceptation). Google annonce de 5 minutes à quelques heures avant que le nouveau client soit pris en compte.
- [ ] Vérifier que l'écran de consentement OAuth du projet n'est pas en mode « Test » : sinon seuls les comptes de la liste des utilisateurs de test peuvent se connecter.
- [ ] Si la connexion par Google échoue sur la version Google Play : ajouter un client pour la clé « post-quantique » de la Play Console (SHA-1 `1C:53:8A:64:1A:DF:58:D4:42:FC:55:CC:00:74:26:2D:4F:51:10:DF` et `5E:DC:E2:4D:F4:C9:B6:57:92:2C:4D:CA:86:F3:CE:2E:1E:C4:8D:9D`), comme pour NautiLink.
- [ ] Connexion par Apple : vérifier que l'URL de retour de Roadlink est déclarée dans l'identifiant de service Apple `org.moulard.nautilink.web`.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
