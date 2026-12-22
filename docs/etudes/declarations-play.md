# Déclarations de la Play Console : réponses préparées (TODO-8.5, TODO-8.7)

Rédigé le 2026-12-22. **Réponses proposées, non validées** : ce sont des déclarations faites au nom de l'éditeur, que seul l'utilisateur peut valider et saisir. Elles s'appuient sur le code de l'application (`app/android/app/src/main/AndroidManifest.xml`, `app/pubspec.yaml`), sur la [politique de confidentialité](../textes/confidentialite.md) et sur les règles citées. Les intitulés de Google sont donnés de mémoire : les contrôler à l'écran. Contexte et textes des fiches : [fiches-stores](fiches-stores.md) ; procédure : [publication-stores](publication-stores.md).

Dans la Play Console, ces étapes sont dans « Tableau de bord » → « Terminer la configuration de votre appli » (10 tâches sur 11 restantes le 2026-12-22) ; l'envoi de la fiche pour examen reste verrouillé tant qu'elles ne sont pas faites.

## 1. Avant de répondre : un écart à trancher

Le manifeste de l'application déclare `SEND_SMS` et le code envoie des SMS sans geste (`MainActivity.kt`, `sms.dart`), alors que [D-54](../07-decisions.md#d-54) et [D-70](../07-decisions.md#d-70) décident de publier d'abord avec des SMS préremplis et de demander l'autorisation à Google ensuite. Tant que `SEND_SMS` est dans l'application, Google Play demande le formulaire « SMS and call log permissions » et peut refuser la version. Voir [Q-94](../06-questions-ouvertes.md#q-94). Les réponses ci-dessous valent dans les deux cas, sauf la ligne « Autorisations sensibles » du § 8.

## 2. Politique de confidentialité

- Adresse demandée : une page Web publique, sans connexion. Proposition provisoire : `https://github.com/gmoulard/roadlink/blob/main/docs/textes/confidentialite.md` (lisible par tous, déjà citée sur le site). À terme : une page propre du site de présentation ([Q-95](../06-questions-ouvertes.md#q-95)).
- Le texte est dans [confidentialite](../textes/confidentialite.md), complété le 2026-12-22 (jeton de notification, achat, connexion Google ou Apple). **Il reste non validé** : adresse et contact de l'éditeur « à compléter », relecture par un juriste (NL-RG-DON-03).

## 3. Accès à l'application

Réponse : « Tout ou partie de mon application est restreint » (connexion obligatoire, [RG-APP-02](../02-regles-metier.md#rg-app-02)). Il faut donner un compte de test que la relecture peut utiliser sans validation de téléphone ni de code reçu par e-mail. **À faire par l'utilisateur** : créer ce compte (e-mail et mot de passe, avec l'avertissement accepté) et le saisir dans « Informations de connexion » ; je ne crée pas de compte et ne saisis pas de mot de passe. Ajouter : « Touchez Partir pour démarrer une sortie ; le bouton SOS est en haut à droite. »

## 4. Annonces

« Non, mon application ne contient pas d'annonces. » Pas de publicité avant 50 000 utilisateurs actifs ([D-73](../07-decisions.md#d-73)), et aucune bibliothèque publicitaire dans `pubspec.yaml`.

## 5. Classification du contenu (questionnaire IARC)

Adresse de contact : celle du compte développeur. Catégorie proposée : « Utilitaire, productivité, communication ou autre ». Réponses :

| Question | Réponse |
|----------|---------|
| Violence, sang, peur | Non |
| Contenu sexuel, nudité | Non |
| Langage grossier | Non |
| Substance contrôlée (drogue, alcool, tabac) | Non |
| Jeux d'argent | Non |
| Les utilisateurs échangent des contenus ou communiquent | Oui, avec les amis choisis par l'utilisateur (notes, photos, messages vocaux) ; pas de contenu public |
| L'application partage la position de l'utilisateur | Oui, avec les amis choisis |
| Achats numériques | Oui (abonnement commun, [D-51](../07-decisions.md#d-51)) |
| Contenu non modéré généré par les utilisateurs ouvert à tous | Non |

Résultat attendu : tous publics, avec la mention « partage de la position ». À contrôler à l'écran.

## 6. Public cible

Proposition (non validée) : **18 ans et plus**. Raison : l'application prévient des amis par SMS et par e-mail et partage la position ; viser des enfants imposerait les règles « familles » de Google et le consentement parental. Choisir un public plus jeune est une décision de l'utilisateur : [Q-95](../06-questions-ouvertes.md#q-95). Réponses associées : l'application n'est pas conçue pour les enfants ; elle ne s'adresse pas aux enfants dans sa présentation.

## 7. Sécurité des données

Le service est celui de NautiLink ([D-21](../07-decisions.md#d-21)) : toutes les données vont au serveur commun en HTTPS (`https://app.nautilink.org/nautilink/api`). Pas d'outil de mesure d'audience ni de rapport de plantage dans `pubspec.yaml` ; Firebase sert aux notifications seulement.

**Question 1 — Collecte ou partage : « Oui ».** **Question 2 — Chiffrement en transit : « Oui ».** **Question 3 — Suppression : « Oui, les utilisateurs peuvent demander la suppression »**, dans l'application (« Supprimer mon compte », NL-RG-CPT-14) ; Google demande aussi une adresse Web de demande de suppression : [Q-95](../06-questions-ouvertes.md#q-95).

| Catégorie de Google | Donnée | Collectée | Partagée | Obligatoire | Finalité |
|---------------------|--------|-----------|----------|-------------|----------|
| Position | Position précise | Oui | Non (1) | Oui, pour partir | Fonctionnement de l'application |
| Position | Position approximative | Oui (même point) | Non (1) | Oui | Fonctionnement |
| Informations personnelles | Nom | Oui | Non (1) | Oui | Fonctionnement, gestion du compte |
| Informations personnelles | Adresse e-mail | Oui | Non (1) | Oui | Fonctionnement, gestion du compte, communications |
| Informations personnelles | Numéro de téléphone | Oui | Non (1) | Non (SMS aux amis) | Fonctionnement |
| Informations personnelles | Identifiants de l'utilisateur (compte, identifiant Google ou Apple) | Oui | Non | Oui | Gestion du compte |
| Photos et vidéos | Photos | Oui | Non (1) | Non | Fonctionnement |
| Fichiers audio | Enregistrements vocaux | Oui | Non (1) | Non | Fonctionnement |
| Activité dans l'application | Contenus saisis (notes, nom de l'aventure) | Oui | Non (1) | Non | Fonctionnement |
| Identifiants d'appareil ou autres | Jeton de notification (Firebase Cloud Messaging) | Oui | Non (2) | Oui | Fonctionnement (notifications) |
| Infos financières | Historique des achats (reçu de l'abonnement) | Oui | Non | Non | Fonctionnement (droit à l'abonnement) |
| Infos et performances de l'application | Journaux techniques du serveur | Oui | Non | Oui | Sécurité, pannes |

(1) Les amis voient les données selon l'accès choisi par l'utilisateur : c'est une action de l'utilisateur, pas un partage avec un tiers. Google range ce cas dans les exceptions de la définition du « partage » ; à confirmer à l'écran avant de cocher « Non partagée ».
(2) Le jeton passe par le service de Google (Firebase) comme prestataire de l'envoi des notifications : exception « prestataire de services ».

Les « amis » (e-mail et téléphone saisis par l'utilisateur) entrent dans les lignes « Adresse e-mail » et « Numéro de téléphone » : Roadlink ne lit pas le carnet d'adresses du téléphone (pas d'autorisation `READ_CONTACTS`). Les données sont conservées selon la [politique](../textes/confidentialite.md) (NL-RG-DON-01, NL-RG-DON-02, NL-RG-ECO-14). La carte des trous de réseau ne contient que des nombres, sans compte ni heure (NL-RG-DON-04) : rien à déclarer.

## 8. Autres déclarations

| Déclaration | Réponse proposée | Remarque |
|-------------|------------------|----------|
| Applis gouvernementales | Non | |
| Fonctionnalités financières | Aucune | L'abonnement par achat intégré n'en fait pas partie |
| Santé | Non, pas une application de santé | Distance, durée et vitesse d'une sortie ne sont pas des données de santé ; à contrôler si une fonction de forme est ajoutée |
| Catégorie | « Voyages et infos locales » ou « Cartes et navigation » | Au choix de l'utilisateur ([fiches-stores](fiches-stores.md) § 2) |
| Coordonnées | E-mail public, site `https://gmoulard.github.io/roadlink/` | L'e-mail est à fournir par l'utilisateur |
| Service de premier plan « position » | Oui : suivi de la sortie écran éteint, démarré par l'utilisateur avec une notification permanente (NL-RG-AND-05) | Google demande une description et une vidéo de démonstration de la fonction (« Autorisations des services de premier plan ») |
| Position en arrière-plan | Non déclarée : le manifeste n'a pas `ACCESS_BACKGROUND_LOCATION`, le service de premier plan suffit | La vidéo de [fiches-stores](fiches-stores.md) § 4 sert pour le service de premier plan |
| Autorisations sensibles | `SEND_SMS` : formulaire des SMS (voir § 1). `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` : Google en limite l'usage à des fonctions de base gênées par l'économie d'énergie (règle lue de mémoire, non relue) ; justification : la veille de sécurité ([veille-telephone](veille-telephone.md)) | À relire dans la politique de Google avant l'envoi |

## 9. Ordre conseillé dans la Play Console

1. Trancher [Q-94](../06-questions-ouvertes.md#q-94) (retirer `SEND_SMS` de la première version ou préparer le formulaire).
2. Créer le compte de test (§ 3), puis saisir : politique de confidentialité, accès, annonces, classification, public cible, sécurité des données, autres déclarations, catégorie et coordonnées.
3. Envoyer la fiche pour examen depuis « Vue d'ensemble de la publication ».
4. Pour la production : un test fermé de 12 testeurs pendant 14 jours (compte personnel), indiqué par le tableau de bord de la console le 2026-12-22.
