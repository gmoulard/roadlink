# Actions à valider

Actions de la [feuille de route](TODO.md) faites, dont toutes les vérifications automatisables sont passées et pour lesquelles il ne reste qu'un constat humain (`[?]`) : essai sur un vrai appareil, relecture, accord. Mêmes sections que le TODO ; l'identifiant mène à la fiche, où la section « Validation humaine attendue » dit quoi constater. Une fois le constat fait, l'action passe en `[x]` et sa ligne est déplacée dans [Actions réalisées](Todo-done.md) ; si la personne trouve un défaut, la ligne retourne dans le TODO en `[~]`.

## 2. Études

- [?] **[TODO-2.2](item/TODO-2.2.md)**: Nom « Roadlink » : INPI, EUIPO, domaines, réseaux sociaux, stores ([D-55](../07-decisions.md#d-55)). Dépend de : aucune ; à faire par l'utilisateur pour l'INPI, dont le site refuse les robots. Fait (2026-12-19) : [étude](../etudes/nom-roadlink.md), antériorités par moteur de recherche (trois entreprises de transport nommées Roadlink, aucune application). Reste à l'utilisateur : INPI, EUIPO, TMview, OMPI (classes 9, 39, 42), domaines, réseaux sociaux, noms dans les stores ; confirmer ou changer le nom.
- [?] **[TODO-2.3](item/TODO-2.3.md)**: Dénivelé : choisir le service d'altitude du terrain et l'essayer sur de vraies sorties ([D-53](../07-decisions.md#d-53)). Dépend de : TODO-4.7. Fait (2026-12-19) : [étude](../etudes/altitude-denivele.md) des candidats (non relus sur les sites officiels), décision [D-67](../07-decisions.md#d-67). [!] débloquée. Reste : essai sur trois sorties réelles avant de figer le service.
- [?] **[TODO-2.4](item/TODO-2.4.md)**: Abonnement commun ([D-24](../07-decisions.md#d-24)) : règles d'Apple et de Google sur un achat qui ouvre des fonctions dans une autre application du même auteur. Dépend de : aucune.
- [?] **[TODO-2.5](item/TODO-2.5.md)**: Veille : faire sonner un téléphone en silencieux ou en veille, sur Android et sur iPhone (où Apple réserve ce droit à certaines applications), et détecter l'immobilité sans vider la batterie … Dépend de : aucune. Fait (2026-12-17) : étude [veille-telephone](../etudes/veille-telephone.md), décision [D-50](../07-decisions.md#d-50). Fait aussi (2026-12-19) : setAlarmClock relu (part en Doze, permission `SCHEDULE_EXACT_ALARM`). Reste : relire « Ne pas déranger », Time Sensitive, CMMotionActivity et géorepérage ; sonnerie en silencieux tranchée ([D-50](../07-decisions.md#d-50)) : notification normale ; essais sur téléphones.
- [?] **[TODO-2.6](item/TODO-2.6.md)**: Couverture du réseau mobile à terre ([étude](../etudes/couverture-reseau.md), étude commune dans NautiLink). Dépend de : NL-TODO-2.86.


## 3. Préparation et maquettes

- [?] **[TODO-3.2](item/TODO-3.2.md)**: Maquettes de la confirmation du SOS, de « Que faire maintenant », de la question « Tout va bien ? » et du réglage de la veille dans « Paramètres ». Dépend de : TODO-1.3.
- [?] **[TODO-3.3](item/TODO-3.3.md)**: Maquettes de « Partir à plusieurs ». Dépend de : TODO-1.5.
- [?] **[TODO-3.4](item/TODO-3.4.md)**: Logo et icône de l'application, images des stores. Dépend de : TODO-2.2.
- [?] **[TODO-3.5](item/TODO-3.5.md)**: Scénarios de tests : un au moins par règle propre à Roadlink. Dépend de : LOT-2. Faite le 2026-12-22 : tous les `RG-` en vigueur ont un scénario ou la raison de son absence ([section 9](../tests/scenarios-fonctionnels.md#9-règles-sans-scénario-propre)) ; reste la relecture par l'utilisateur.


## 4. Serveur commun (dépôt NautiLink)

- [?] **[TODO-4.1](item/TODO-4.1.md)**: Champ `application` sur la navigation, le bateau et l'appareil, et filtre sur les listes (ajout A1, [RG-APP-04](../02-regles-metier.md#rg-app-04), [RG-APP-05](../02-regles-metier.md#rg-app-05)). Dépend de : aucune. Contenu des listes : [RG-APP-08](../02-regles-metier.md#rg-app-08).
- [?] **[TODO-4.2](item/TODO-4.2.md)**: Types de sortie (ajout A2, [RG-TYP-01](../02-regles-metier.md#rg-typ-01) à [RG-TYP-06](../02-regles-metier.md#rg-typ-06)) : création, ordre du dernier utilisé, retrait sans perte des sorties. Dépend de : TODO-4.1.
- [?] **[TODO-4.3](item/TODO-4.3.md)**: Événement « Tout va bien » (ajout A3, [RG-SOR-05](../02-regles-metier.md#rg-sor-05)) et phrase du signe de vie (RG-SOR-06). Dépend de : TODO-4.1, TODO-1.2.
- [?] **[TODO-4.4](item/TODO-4.4.md)**: Pour une sortie : alerte après le délai sans position choisi au départ ([D-38](../07-decisions.md#d-38)) et SOS avec un texte à terre, pas de météo en mer (ajouts A4 à A6) … Dépend de : TODO-4.1, TODO-1.3 pour le texte.
- [?] **[TODO-4.5](item/TODO-4.5.md)**: Marque par application : e-mails, notifications, SMS et pages Web aux couleurs et au vocabulaire de Roadlink, en cinq langues (ajout A7, [RG-APP-04](../02-regles-metier.md#rg-app-04)) … Dépend de : TODO-4.1.
- [?] **[TODO-4.6](item/TODO-4.6.md)**: Réglages par application : paquet Android, identifiant iPhone, produit payant, notifications (ajout A8, [RG-ECO-02](../02-regles-metier.md#rg-eco-02)). Dépend de : TODO-4.1, TODO-1.4.
- [?] **[TODO-4.7](item/TODO-4.7.md)**: Altitude des points et dénivelé (ajout A9, [RG-BOK-04](../02-regles-metier.md#rg-bok-04)). Dépend de : TODO-4.1.
- [?] **[TODO-4.8](item/TODO-4.8.md)**: Participants de comptes différents, auteur de chaque ligne (ajout A10, [RG-GRP-01](../02-regles-metier.md#rg-grp-01), [RG-GRP-02](../02-regles-metier.md#rg-grp-02)). Dépend de : TODO-1.5, TODO-4.3.
- [?] **[TODO-4.9](item/TODO-4.9.md)**: Veille : alerte « ne répond pas » envoyée par le téléphone et sa fin, réglage de la veille, notification « Tout va bien » que l'ami peut couper (ajout A11) … Dépend de : TODO-4.3, TODO-4.4.
- [?] **[TODO-4.10](item/TODO-4.10.md)**: Alerte d'une sortie renseignée ([RG-VEI-05](../02-regles-metier.md#rg-vei-05), NL-RG-NOT-11) : paragraphe « Réseau mobile » avec les mots de Roadlink, après la phrase générale … Dépend de : TODO-4.4, NL-TODO-4.59.


## 5. Application mobile

- [?] **[TODO-5.1](item/TODO-5.1.md)**: Copie de l'application NautiLink dans `app/`, avec le nom et l'identifiant de Roadlink, branchée sur l'API commune. Dépend de : TODO-1.4.
- [?] **[TODO-5.2](item/TODO-5.2.md)**: Retrait de ce qui ne vaut pas à terre ([RG-APP-07](../02-regles-metier.md#rg-app-07)) : météo, Windy, balisage, mémo, « PAN - Incident », chef de bord, personnes à bord, fiche bateau, destination … Dépend de : TODO-5.1.
- [?] **[TODO-5.3](item/TODO-5.3.md)**: Thème nature : couleurs, polices, paysage, boutons ([D-15](../07-decisions.md#d-15)). Dépend de : TODO-5.1.
- [?] **[TODO-5.4](item/TODO-5.4.md)**: Accueil et écran de départ : types de sortie, nom, amis alertés ([RG-SOR-02](../02-regles-metier.md#rg-sor-02)) … Dépend de : TODO-5.2, TODO-5.3, TODO-4.2, TODO-1.2. Délai « Pas de réseau » au départ ([D-38](../07-decisions.md#d-38), [D-39](../07-decisions.md#d-39)).
- [?] **[TODO-5.5](item/TODO-5.5.md)**: Sortie en cours : carte, dernier point, durée, distance, moments, réglages de la sortie, « Envoyer le lien » ([RG-SOR-04](../02-regles-metier.md#rg-sor-04)) … Dépend de : TODO-5.4.
- [?] **[TODO-5.6](item/TODO-5.6.md)**: « Tout va bien » ([RG-SOR-05](../02-regles-metier.md#rg-sor-05)). Dépend de : TODO-5.5, TODO-4.3.
- [?] **[TODO-5.7](item/TODO-5.7.md)**: « Je suis rentré », rappel d'arrêt et heure de retour corrigée ([RG-SOR-08](../02-regles-metier.md#rg-sor-08) à [RG-SOR-10](../02-regles-metier.md#rg-sor-10)). Dépend de : TODO-5.5, TODO-1.2.
- [?] **[TODO-5.8](item/TODO-5.8.md)**: SOS à terre ([RG-SOS-01](../02-regles-metier.md#rg-sos-01) à [RG-SOS-04](../02-regles-metier.md#rg-sos-04)). Dépend de : TODO-3.2, TODO-4.4.
- [?] **[TODO-5.9](item/TODO-5.9.md)**: Logbook et page de l'aventure, ajout et correction après la sortie ([RG-LOG-01](../02-regles-metier.md#rg-log-01) à [RG-LOG-04](../02-regles-metier.md#rg-log-04)) … Dépend de : TODO-5.7. Fait (2026-12-19) : l'écran « Modification de l'aventure » hérité de NautiLink permettait déjà d'ajouter une note ou une photo, de corriger ou retirer une ligne ; ajout de la note vocale après la sortie (`ajouterAuJournal`, essai `ajout_vocal_test.dart`), libellés « Type de sortie » et textes sans « bateau » ni « navigation » en cinq langues. À valider sur un téléphone.
- [?] **[TODO-5.10](item/TODO-5.10.md)**: Book : liste, filtres, carte générale, statistiques ([RG-BOK-01](../02-regles-metier.md#rg-bok-01) à [RG-BOK-05](../02-regles-metier.md#rg-bok-05)). Dépend de : TODO-5.9, TODO-4.7. [!] carte générale débloquée : requête du serveur ([D-65](../07-decisions.md#d-65)). Fait en partie (2026-12-19) : filtre par type dans la liste des sorties, écran « Statistiques » (nombre, kilomètres, durée, au total, par année et par type), cinq langues, essai `statistiques_book_test.dart`. Reste : carte générale (RG-BOK-02), dénivelé (TODO-4.7, D-53), statistiques du Web.
- [?] **[TODO-5.12](item/TODO-5.12.md)**: « Mes amis » ([RG-PAR-01](../02-regles-metier.md#rg-par-01)). Dépend de : TODO-5.3.
- [?] **[TODO-5.13](item/TODO-5.13.md)**: « Paramètres » ([RG-PRM-01](../02-regles-metier.md#rg-prm-01), [RG-PRM-02](../02-regles-metier.md#rg-prm-02), [RG-TYP-06](../02-regles-metier.md#rg-typ-06)). Dépend de : TODO-5.12.
- [?] **[TODO-5.14](item/TODO-5.14.md)**: « Offre et abonnement » commun ([RG-ECO-02](../02-regles-metier.md#rg-eco-02), [RG-ECO-03](../02-regles-metier.md#rg-eco-03)). Dépend de : TODO-4.6, TODO-2.4.
- [?] **[TODO-5.15](item/TODO-5.15.md)**: Partir à plusieurs ([RG-GRP-01](../02-regles-metier.md#rg-grp-01), [RG-GRP-02](../02-regles-metier.md#rg-grp-02)). Dépend de : TODO-3.3, TODO-4.8.
- [?] **[TODO-5.16](item/TODO-5.16.md)**: Veille : détection de l'immobilité, question « Tout va bien ? », alerte sans réponse ([RG-VEI-01](../02-regles-metier.md#rg-vei-01) à [RG-VEI-06](../02-regles-metier.md#rg-vei-06)). Dépend de : TODO-1.3, TODO-2.5, TODO-3.2, TODO-4.9. [!] débloquée : un point reçu lève l'alerte, règle écrite gardée ([D-62](../07-decisions.md#d-62)).
- [?] **[TODO-5.17](item/TODO-5.17.md)**: Couverture dans l'application ([D-36](../07-decisions.md#d-36)) : « Réseau de mon téléphone » dans « Paramètres » (NL-RG-PRM-10, repris de NL-TODO-5.94) … Dépend de : TODO-5.5, NL-TODO-5.94, NL-TODO-5.95, NL-TODO-5.96. À demander pendant la réalisation : rappel du 112 quand l'opérateur est inconnu.
- [?] **[TODO-5.18](item/TODO-5.18.md)**: Bouton « Log de nav » renommé « Liste des sorties », ainsi que le titre de l'écran et le titre « Log de nav de {voyageur} sur {bateau} » de la liste. Dépend de : TODO-5.2.
- [?] **[TODO-5.19](item/TODO-5.19.md)**: « Couverture réseau » dans le menu ⋮ de l'accueil, vers la carte publique de l'Application web ([RG-CAR-03](../02-regles-metier.md#rg-car-03), [D-46](../07-decisions.md#d-46)). Dépend de : aucune.
- [?] **[TODO-5.20](item/TODO-5.20.md)**: Bouton « Carte » sur la sortie en cours, comme NautiLink ([RG-SOR-15](../02-regles-metier.md#rg-sor-15), [D-48](../07-decisions.md#d-48)). Dépend de : aucune.
- [?] **[TODO-5.21](item/TODO-5.21.md)**: Bloc chronomètre de la sortie en cours au même format que celui de l'écran de navigation de NautiLink (NL-RG-NAV-10, NL-D-229, NL-D-400, NL-D-402) : temps écoulé depuis le départ, distance, météo. Dépend de : TODO-5.5 ; météo de terre selon [D-52](../07-decisions.md#d-52) ; [!] débloquée : température et pluie relevées par le serveur ([D-64](../07-decisions.md#d-64)).
- [?] **[TODO-5.22](item/TODO-5.22.md)**: Le petit personnage (« mignion ») qui bouge sur l'écran, comme dans NautiLink, à la même taille (4 × 6 mm), avec la case « Mignon » ([RG-APP-10](../02-regles-metier.md#rg-app-10)). Dépend de : aucune.
- [?] **[TODO-5.23](item/TODO-5.23.md)**: Photos prises dans l'application enregistrées dans la galerie ([RG-APP-11](../02-regles-metier.md#rg-app-11)). Dépend de : aucune.
- [?] **[TODO-5.24](item/TODO-5.24.md)**: « Instruments » : carte et vitesse ([RG-SOR-17](../02-regles-metier.md#rg-sor-17)). Dépend de : aucune.
- [?] **[TODO-5.25](item/TODO-5.25.md)**: Plus de bouton « Tout va bien » sur la sortie en cours ([D-86](../07-decisions.md#d-86)). Dépend de : aucune.
- [?] **[TODO-5.26](item/TODO-5.26.md)**: Reprendre une sortie terminée et la redémarrer ([RG-SOR-18](../02-regles-metier.md#rg-sor-18)). Dépend de : aucune.
- [?] **[TODO-5.28](item/TODO-5.28.md)**: « Vitesse » et trait de direction de la « Carte » : mesures du GPS rejetées sur certains Android ([D-89](../07-decisions.md#d-89), [D-90](../07-decisions.md#d-90), application 0.9.1). Dépend de : aucune. Reste : essais sur téléphone.
- [?] **[TODO-5.29](item/TODO-5.29.md)**: Cartes en mode nuit : tuiles rougies sur fond noir ([RG-VIT-08](../02-regles-metier.md#rg-vit-08), [D-91](../07-decisions.md#d-91)). Dépend de : aucune. Reste : constat de nuit sur téléphone.
- [?] **[TODO-5.30](item/TODO-5.30.md)**: Vitesse et route du GPS sans lissage ([D-92](../07-decisions.md#d-92)). Dépend de : aucune. Reste : essai en déplacement.
- [?] **[TODO-6.7](item/TODO-6.7.md)**: Textes publics sans « Tout va bien ». Dépend de : TODO-5.25.


## 6. Web

- [?] **[TODO-6.3](item/TODO-6.3.md)**: Site de présentation, en français et en anglais, avec conditions, confidentialité et avertissement. Dépend de : TODO-1.4, TODO-3.4.
- [?] **[TODO-6.5](item/TODO-6.5.md)**: Site de présentation transformé en site de promotion, dont le seul but est de faire installer et utiliser l'application. Dépend de : TODO-6.3, TODO-3.4 ; liens des stores : TODO-8.5. Fait (2026-12-19) : site 0.3.0 avec cas d'usage, trois étapes, FAQ, boutons App Store et Google Play « Bientôt » (sans lien, rien n'est publié). Fait (2026-12-20), à la demande de l'utilisateur : site 0.4.0 avec le lien du test interne de Google Play (sur invitation) et l'APK de la dernière release. Reste : liens publics des stores (TODO-8.5, 8.7), captures de l'application réelle, bouton visible sans défiler à constater sur un petit téléphone, validation par l'utilisateur.


## 8. Essais et publication

- [?] **[TODO-8.1](item/TODO-8.1.md)**: Construction de l'APK et de l'IPA par GitHub, envoi à TestFlight. Dépend de : TODO-5.8.
- [?] **[TODO-8.3](item/TODO-8.3.md)**: Avertissement bêta de Roadlink, qui dit que l'application n'est pas un moyen de secours. Dépend de : TODO-1.3.
- [?] **[TODO-8.4](item/TODO-8.4.md)**: Conditions, confidentialité : deux applications, un compte ([RG-PRM-02](../02-regles-metier.md#rg-prm-02)) ; carte des trous de réseau vécus, à laquelle les sorties contribuent (NL-D-382). Dépend de : TODO-6.3. Fait (2026-12-19) : [conditions](../textes/conditions.md) et [confidentialité](../textes/confidentialite.md) rédigées, non validées. Reste : relecture par un juriste, mentions légales (adresse, contact, médiation), type d'achat et remboursements ([D-51](../07-decisions.md#d-51)), confirmer que les sorties alimentent la carte des trous de réseau, services extérieurs à lister.
- [?] **[TODO-8.5](item/TODO-8.5.md)**: Fiches des stores, sans « gratuit » dans le titre ([D-55](../07-decisions.md#d-55)), titre « Roadlink » (« Roadlink Aventures » sur l'App Store, [D-77](../07-decisions.md#d-77)), sous-titre … Dépend de : TODO-3.4. Fait (2026-12-19) : textes, description longue fr/en, mots-clés, déclarations dans [fiches-stores](../etudes/fiches-stores.md), non validés. Reste : validation par l'utilisateur, sous-titre de 36 caractères au-dessus de la limite de 30 de l'App Store ([D-69](../07-decisions.md#d-69)), captures réelles, saisie dans les consoles (comptes de l'utilisateur).
- [?] **[TODO-8.6](item/TODO-8.6.md)**: Demande à Google Play pour les SMS automatiques ([D-54](../07-decisions.md#d-54)). Dépend de : TODO-8.5. Fait (2026-12-19) : argumentaire et risque de refus rédigés ([fiches-stores](../etudes/fiches-stores.md) § 5) ; rien à déposer tant que D-54 (SMS préremplis) est la version publiée. Reste : relire la politique Google Play, décider de déposer ([D-70](../07-decisions.md#d-70)), dépôt par l'utilisateur dans la Play Console.
- [?] **[TODO-8.7](item/TODO-8.7.md)**: Soumission à l'App Store et à Google Play. Dépend de : TODO-8.2, TODO-8.4, TODO-8.5 ; accord de l'utilisateur. Fait (2026-12-19) : liste de contrôle ([fiches-stores](../etudes/fiches-stores.md) § 6). Reste tout le reste : comptes développeur, secrets, soumission, accord de l'utilisateur.


## 9. Évolutions futures

- [?] **[TODO-9.1](item/TODO-9.1.md)**: Plan IGN comme second fond de carte en France. Dépend de : LOT-11. Étude faite : [plan-ign](../etudes/plan-ign.md). [!] débloquée : [D-71](../07-decisions.md#d-71).
- [?] **[TODO-9.2](item/TODO-9.2.md)**: Cartes hors ligne et hébergeur de cartes ([D-58](../07-decisions.md#d-58)). Dépend de : LOT-11. Étude faite : [cartes-hors-ligne](../etudes/cartes-hors-ligne.md). [!] débloquée : cache des tuiles vues, pas de serveur ([D-72](../07-decisions.md#d-72)). Fait (2026-12-19, [D-74](../07-decisions.md#d-74)) : tuiles par le relais du serveur commun avec secours direct, cache sans limite de temps et sa taille dans « Paramètres » ; Fait (2026-12-19, [D-76](../07-decisions.md#d-76)) : préchargement au démarrage (9,26 km, zoom 14). Reste [Q-88](../06-questions-ouvertes.md#q-88), [Q-89](../06-questions-ouvertes.md#q-89) et [Q-92](../06-questions-ouvertes.md#q-92) (plan IGN).
- [?] **[TODO-9.3](item/TODO-9.3.md)**: Publicité ([D-56](../07-decisions.md#d-56)). Dépend de : LOT-11. Étude faite : [publicite](../etudes/publicite.md). [!] débloquée : pas avant 50 000 actifs ([D-73](../07-decisions.md#d-73)).
