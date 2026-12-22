# TODO-5.4 — Accueil et écran de départ : types de sortie, nom, amis alertés (RG-SOR-02) …

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-5
- **Dépend de** : TODO-5.2, TODO-5.3, TODO-4.2, TODO-1.2. Délai « Pas de réseau » au départ ([D-38](../../07-decisions.md#d-38), [D-39](../../07-decisions.md#d-39))

## Références

Citées dans le texte de l'action : D-38, D-39, D-44, D-68, RG-SOR-02, RG-TYP-01, RG-TYP-05, RG-TYP-06, RG-TYP-08.

## Objectif

Accueil et écran de départ : types de sortie, nom, amis alertés ([RG-SOR-02](../../02-regles-metier.md#rg-sor-02), [RG-TYP-01](../../02-regles-metier.md#rg-typ-01) à [RG-TYP-05](../../02-regles-metier.md#rg-typ-05)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-17), à la demande de l'utilisateur ([D-44](../../07-decisions.md#d-44)) : types de sortie en pastilles à la place du bateau, « Autre », type créé au départ, liste des types lue avec `?application=fil_de_route`. Fait aussi (2026-12-19) : bouton « Partir » en fil jaune, texte encre. Fait aussi (2026-12-19) : champ « Nom de l'aventure (facultatif) », donné au serveur après le début (`PATCH /v1/navigations/{id}`). Fait aussi (2026-12-19) : menu « Délai « Pas de réseau » » de 15 minutes à 12 heures par quart d'heure, délai de la sortie précédente (1 heure à la première), envoyé au serveur (`delaiSansPointMinutes`, TODO-4.4). Fait aussi (2026-12-19) : sans nom, l'application donne au serveur « <type> du <date> » (« Balade du 17 décembre »), dans les cinq langues ; hors connexion, le nom du serveur (bateau et heure) reste. Reste : retrait d'un type (RG-TYP-06), noms des types de base dans les autres langues, essais à constater dans « AppVerification ».
- Fait (2026-12-19) : types de base Balade, Marche, Roller, Vélo traduits à l'affichage dans les cinq langues, le nom français restant l'identité `cleType` (RG-TYP-08, D-68) ; essai `type_affiche_test.dart`.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
