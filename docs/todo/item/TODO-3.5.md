# TODO-3.5 — Scénarios de tests : un au moins par règle propre à Roadlink

- **Section du TODO** : 3. Préparation et maquettes
- **Lot** : LOT-9
- **Dépend de** : LOT-2

## Références

Citées dans le texte de l'action : RG-BOK-04.

## Objectif

Scénarios de tests : un au moins par règle propre à Roadlink.

## Critères d'acceptation

chaque règle `RG-` en vigueur a un scénario, ou la raison de son absence.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-17) : scénarios des règles déjà décidées. Fait aussi : scénarios des règles VIT, BOK, PAR, GRP, WEB, ECO, SOR, CAR restantes. Fait (2026-12-19) : TS-BOK-04 (RG-BOK-04, dénivelé), écrit. Reste : relecture par l'utilisateur.

## Validation humaine attendue

Relire `docs/tests/scenarios-fonctionnels.md` : les scénarios ajoutés le 2026-12-22 sont-ils justes et suffisants ? Si oui, la ligne de `Todo-done.md` passe en `[x]`.

## Compte rendu

2026-12-22 : ajout de TS-APP-08, TS-APP-09, TS-TYP-06, TS-TYP-07, TS-SOR-14 à TS-SOR-16, TS-CAR-02 à TS-CAR-07, TS-PRM-02, TS-WEB-02. Les règles RG-APP-06 (règles communes, scénarios dans NautiLink) et RG-SOR-14 (abandonnée) n'ont pas de scénario propre : la raison est dans la section 9 du fichier de scénarios. `python3 outils/verifier-docs.py` : aucune erreur. Aucune règle métier modifiée, aucune question ouverte nécessaire. Les scénarios ajoutés sont rédigés d'après le texte des règles, sans essai sur l'application.



Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
