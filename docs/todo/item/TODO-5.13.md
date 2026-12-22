# TODO-5.13 — « Paramètres » (RG-PRM-01, RG-PRM-02, RG-TYP-06)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-8
- **Dépend de** : TODO-5.12

## Références

Citées dans le texte de l'action : D-45, D-66, RG-PRM-01, RG-PRM-02, RG-TYP-06.

## Objectif

« Paramètres » ([RG-PRM-01](../../02-regles-metier.md#rg-prm-01), [RG-PRM-02](../../02-regles-metier.md#rg-prm-02), [RG-TYP-06](../../02-regles-metier.md#rg-typ-06)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : rubriques « Mes sorties » (mes amis, lien de chaque aventure, rappel d'arrêt, veille, délai de « En pause », durée du « Tout va bien » en tête) et « Mes types de sortie » (retrait d'un type ajouté par `masque`, RG-TYP-06) à la place de « Bateaux » ; interrupteur SMS « Tout va bien », désactivé par défaut (**c'est ce réglage que TODO-5.6 lit**, `DepotReel.smsToutVaBien`) ; rappel d'arrêt et veille (`DepotReel.rappelArret`, `DepotReel.veille`) coupent vraiment le rappel et la question. Ces réglages sont gardés sur le téléphone faute de champs du serveur : voir [D-66](../../07-decisions.md#d-66). Reste : « Vitesse et cap » (unité en km/h par défaut, TODO-5.11 bloqué par D-45) ; réglages « Quand je suis un ami » à relire contre RG-PRM-01 ; délai de « En pause » et durée du « Tout va bien » pas encore lus par les écrans ; essais lancés (Flutter absent).
- Fait (2026-12-19) : réglages de « Mes sorties » et SMS « Tout va bien » lus et écrits sur le serveur (`PATCH /v1/parametres`, D-66) à la place du stockage local ; les valeurs locales existantes sont envoyées une fois au serveur puis oubliées ; essais `depot_reel_test.dart`, `mon_compte_test.dart`.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
