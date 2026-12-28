# Roadlink — Versions et compatibilité

## 1. Composants

| Composant | Contenu | Version dans |
|-----------|---------|--------------|
| **Application** | Application Flutter, Android et iPhone | `version:` de `app/pubspec.yaml` |
| **Site** | Site de présentation | `site/VERSION` |
| **Serveur commun** | API, pages Web, administration | [`server/VERSION`](https://github.com/gmoulard/nautilink/blob/main/server/VERSION) du dépôt NautiLink |

Format `MAJEUR.MINEUR.CORRECTIF` ([versionnage sémantique](https://semver.org/lang/fr/)), comme NautiLink ([D-75](07-decisions.md#d-75)) :

- **correctif** : correction sans changement de comportement attendu (par exemple une liste qui n'affichait pas les sorties) ;
- **mineur** : nouvelle fonction compatible avec les autres composants de la matrice ;
- **majeur** : rupture de compatibilité (API, format de données) ; tant que le majeur vaut 0, une rupture peut aussi passer par le mineur.

Règles :

- **Une version par changement.** Tout changement du code de l'application (`app/`) change sa version avant la construction suivante, de même pour le site et, dans le dépôt NautiLink, pour le serveur commun ; une construction ne porte jamais le numéro d'un contenu différent.
- **Changer une version** : dans le même commit, le fichier de version du composant, une nouvelle ligne en haut de la matrice ci-dessous (date, versions, serveur commun nécessaire, contenu) et le tableau « Versions » de [`README.md`](../README.md) et de [`README.en.md`](../README.en.md) (nouvelle modification en tête, « avant : » pour les précédentes).
- **Serveur commun** : un ajout du serveur est versionné dans le dépôt NautiLink (`server/VERSION`, version de l'API, matrice de NautiLink) avant que l'application qui s'en sert soit construite ; la colonne « Serveur commun nécessaire » donne la plus ancienne version qui convient.
- **Build** : nombre de commits de `main` (`git rev-list --count HEAD`), le même pour l'APK, l'AAB et l'IPA d'un même commit ; **commit** : SHA sur 7 caractères. La partie « + » de `pubspec.yaml` n'est pas utilisée.
- **Releases GitHub** : une release par construction de `main` dont le code de l'application a changé depuis la dernière (`.github/scripts/release-necessaire.sh`), « Application <version> (build <build>) », étiquette `app-v<version>-<build>`. Une construction d'une autre branche ne produit que des artefacts (`apk`, `aab-google-play`, `ipa`), sans release.
- **Branche** : le travail se fait sur une branche ; `main` du dépôt NautiLink met le serveur de production à jour et n'est fusionnée qu'avec l'accord de l'utilisateur ([D-25](07-decisions.md#d-25)).

## 2. Matrice de compatibilité

La plus récente en haut.

| Date | Application | Site | Serveur commun nécessaire | Contenu |
|------|-------------|------|---------------------------|---------|
| 2026-12-28 | 0.11.1 | 0.4.2 | 0.3.0 | Correctif : téléphone resté à un autre compte, nouvel identifiant et un seul nouvel essai ; secret envoyé aussi avec le réseau du téléphone ([D-93](07-decisions.md#d-93)) |
| 2026-12-27 | 0.9.1 | 0.4.2 | 0.3.0 | Correctif : moyennes, maximum, historique et pauses justes quand la vitesse du GPS est fausse ou peu fiable, sans distance à l'arrêt ([D-90](07-decisions.md#d-90), TODO-5.28) |
| 2026-12-27 | 0.10.0 | 0.4.2 | 0.3.0 | Cartes en mode nuit : tuiles rougies sur fond noir ([RG-VIT-08](02-regles-metier.md#rg-vit-08)) |
| 2026-12-27 | 0.11.0 | 0.4.2 | 0.3.0 | Vitesse instantanée et direction du GPS sans lissage ; bouton « Réactif / Stable / Mixte » retiré ([RG-VIT-09](02-regles-metier.md#rg-vit-09)) |
| 2026-12-27 | 0.9.0 | 0.4.2 | 0.3.0 | Vitesse et direction tirées des positions quand le GPS est peu fiable, incertitudes et source sous l'historique de « Vitesse », GPS en écoute continue sur « Instruments » ([D-89](07-decisions.md#d-89), TODO-5.28) |
| 2026-12-26 | 0.8.0 | 0.4.2 | 0.3.0 | « Reprendre » une sortie terminée (RG-SOR-18, TODO-5.26) |
| 2026-12-25 | 0.7.1 | 0.4.2 | 0.3.0 | Site, conditions, avertissement et fiches des stores sans « Tout va bien » ([D-87](07-decisions.md#d-87), TODO-6.7) |
| 2026-12-25 | 0.7.1 | 0.4.1 | 0.3.0 | Correctifs : plus de point par seconde quand l'application n'est plus à l'écran ; la sortie suivante n'attend plus la fin de l'écoute du GPS |
| 2026-12-25 | 0.7.0 | 0.4.1 | 0.3.0 | Bouton « Tout va bien » retiré de la sortie en cours ([D-86](07-decisions.md#d-86)) |
| 2026-12-25 | 0.6.1 | 0.4.1 | 0.3.0 | Un point GPS par seconde sur « Instruments » ([D-85](07-decisions.md#d-85)) |
| 2026-12-25 | 0.6.0 | 0.4.1 | 0.3.0 | « Instruments » remplace « Carte » : carte avec point de destination et couverture, instrument « Vitesse » ([RG-SOR-17](02-regles-metier.md#rg-sor-17), TODO-5.24) |
| 2026-12-24 | 0.5.0 | 0.4.1 | 0.3.0 | Photos prises enregistrées aussi dans la galerie du téléphone ([RG-APP-11](02-regles-metier.md#rg-app-11), TODO-5.23) |
| 2026-12-24 | 0.4.0 | 0.4.1 | 0.3.0 | Mignon sur tous les écrans, case « Mignon » dans « Paramètres » ([RG-APP-10](02-regles-metier.md#rg-app-10), TODO-5.22) |
| 2026-12-23 | 0.3.2 | 0.4.1 | 0.2.179 | Site : gratuité, absence de publicité et conservation des photos mises en avant ([D-81](07-decisions.md#d-81), TODO-6.6). |
| 2026-12-22 | 0.3.2 | 0.4.0 | 0.2.179 | Correctif : le téléphone envoie son secret à l'enregistrement ([NL-D-429](https://github.com/gmoulard/nautilink)), sans quoi le serveur refusait « Ce téléphone est enregistré par un autre compte NautiLink » à la connexion à un autre compte |
| 2026-12-20 | 0.3.1 | 0.4.0 | 0.2.179 | Site : liens d'installation (test interne de Google Play sur invitation, APK de la dernière release) ; App Store « Bientôt » |
| 2026-12-20 | 0.3.1 | 0.3.0 | 0.2.179 | Correctif : « Début de la sortie » enregistre le téléphone sur le compte juste avant de l'associer au bateau, au lieu du message « Ce téléphone n'est pas enregistré sur votre compte » quand l'enregistrement du démarrage avait échoué sans bruit |
| 2026-12-19 | 0.3.0 | 0.3.0 | 0.2.179 | Cartes comme NautiLink ([D-76](07-decisions.md#d-76)) : journal des positions GPS gardé sur le téléphone et trajet de la carte plein écran tracé d'après lui, mesures toutes les 5 secondes sur « Vitesse et cap » et « Carte » (5 minutes ailleurs, au lieu de 1 seconde), préchargement des tuiles au démarrage, petite carte sans bouton ni légende qui s'ouvre en plein écran au toucher (RG-CAR-07) |
| 2026-12-19 | 0.2.0 | 0.3.0 | 0.2.179 | Couverture du réseau mobile (« Réseau de mon téléphone », bouton « Couverture », trous de réseau, rappel du 112, alerte avec les mots de Roadlink) (TODO-4.10, TODO-5.17) ; cartes alignées sur le relais de tuiles du serveur commun, cache réglable, bouton « Recentrer », trajet tracé ([D-74](07-decisions.md#d-74)) ; historique et liste des amis avec le filtre `application=fil_de_route`, sans lequel les sorties de Roadlink n'apparaissaient pas |
| 2026-12-19 | 0.1.0 | 0.3.0 | 0.2.179 | Première version à essayer : sorties à terre, « Tout va bien ? » et veille, SOS à terre, arrêt oublié, book et statistiques, aventure à plusieurs, lien par sortie, météo de terre, abonnement commun, types de base traduits. Le serveur doit porter les ajouts de la branche claude/blissful-gates-1hwwh8 de NautiLink (lien par sortie, météo de terre, tracés, réglages) : à versionner avant la mise en service. Rien n'est validé sur téléphone |
| 2026-12-19 | 0.0.1 | 0.3.0 | 0.2.114 | Site : « Pour qui », trois étapes, boutons des stores « Bientôt », FAQ, avertissement, conditions et confidentialité (textes non validés) (TODO-6.3, TODO-6.5) |
| 2026-12-17 | 0.0.1 | 0.2.0 | 0.2.114 | Workflows de construction de l'APK et de l'IPA avec release GitHub (TODO-8.1), non vérifiés avant leur premier passage |
| 2026-12-17 | 0.0.1 | 0.2.0 | 0.2.114 | Site sur le modèle de celui de NautiLink : accueil, fonctions, comment ça marche, installer (bientôt), tarifs, NautiLink, à propos ; pages fabriquées par `outils/site.py` |
| 2026-12-17 | 0.0.1 | 0.1.0 | 0.2.114 | Site de présentation sur GitHub Pages : une page en français et en anglais, reprise du README ; ni conditions, ni confidentialité, ni avertissement (TODO-6.3) |
| 2026-12-17 | 0.0.1 | aucun | 0.2.114 | Copie de l'application NautiLink 0.6.23 sous le nom Roadlink ; pas encore à installer : le serveur ne sait pas encore distinguer les deux applications (TODO-4.1) |
| 2026-12-17 | aucune | aucun | aucun | Spécification seule |
