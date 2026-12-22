# TODO-5.10 — Book : liste, filtres, carte générale, statistiques (RG-BOK-01 à RG-BOK-05)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-7
- **Dépend de** : TODO-5.9, TODO-4.7. [!] carte générale débloquée : requête du serveur ([D-65](../../07-decisions.md#d-65)). Fait en partie (2026-12-19) : filtre par type dans la liste des sorties, écran « Statistiques » (nombre, kilomètres, durée, au total, par année et par type), cinq langues, essai `statistiques_book_test.dart`. Reste : carte générale (RG-BOK-02), dénivelé (TODO-4.7, D-53), statistiques du Web

## Références

Citées dans le texte de l'action : D-53, D-65, D-67, RG-BOK-01, RG-BOK-02, RG-BOK-05.

## Objectif

Book : liste, filtres, carte générale, statistiques ([RG-BOK-01](../../02-regles-metier.md#rg-bok-01) à [RG-BOK-05](../../02-regles-metier.md#rg-bok-05)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : carte générale du book (bouton « Carte générale » de la liste), tous les tracés des sorties terminées par `GET /v1/navigations/traces` (une requête par page de 50, jamais une par sortie, RG-BOK-02, D-65), fond uni sans réseau, cinq langues ; essai `detail_reel_test.dart`. Reste : dénivelé (D-67), statistiques du Web.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
