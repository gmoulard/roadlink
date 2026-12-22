# TODO-5.7 — « Je suis rentré », rappel d'arrêt et heure de retour corrigée (RG-SOR-08 à RG-SOR-10)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-5
- **Dépend de** : TODO-5.5, TODO-1.2

## Références

Citées dans le texte de l'action : D-63, RG-SOR-08, RG-SOR-09, RG-SOR-10.

## Objectif

« Je suis rentré », rappel d'arrêt et heure de retour corrigée ([RG-SOR-08](../../02-regles-metier.md#rg-sor-08) à [RG-SOR-10](../../02-regles-metier.md#rg-sor-10)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : rappel d'arrêt de RG-SOR-09 (aussi retour à moins de 200 m du départ depuis 20 min, en plus de 2 h à 20 m) ; à l'arrêt proposé, heure réelle de retour proposée (début de la dernière période immobile), confirmée ou corrigée, envoyée comme heure de fin, et « Corrigée : arrêt oublié jusqu'à <heure> » dans le résultat. Reste : notification au voyageur seul hors de l'application, répétée toutes les 2 h ; inscription de la mention dans le logbook du serveur (voir [D-63](../../07-decisions.md#d-63)) ; essais ; vrai téléphone. Flutter absent : `analyze` et `test` non lancés.
- Constaté (2026-12-19) : la note « Corrigée : arrêt oublié jusqu'à <heure> » écrite par le serveur (D-63) s'affiche dans le logbook de la sortie (essai `detail_reel_test.dart`) ; rien à ajouter côté application.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
