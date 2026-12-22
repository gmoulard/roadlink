# TODO-5.5 — Sortie en cours : carte, dernier point, durée, distance, moments, réglages de la sortie, « Envoyer le lien » (RG-SOR-04) …

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-5
- **Dépend de** : TODO-5.4

## Références

Citées dans le texte de l'action : D-63, RG-PAR-04, RG-PAR-06, RG-SOR-04, RG-SOR-07, RG-SOR-11.

## Objectif

Sortie en cours : carte, dernier point, durée, distance, moments, réglages de la sortie, « Envoyer le lien » ([RG-SOR-04](../../02-regles-metier.md#rg-sor-04), [RG-SOR-07](../../02-regles-metier.md#rg-sor-07), [RG-SOR-11](../../02-regles-metier.md#rg-sor-11), [RG-PAR-06](../../02-regles-metier.md#rg-par-06)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : écran existant (dernier point, durée, distance en km, moments, carte, « Paramètres de cette sortie ») ; bouton « Envoyer le lien » avec le rappel de RG-PAR-06 et le menu de partage (cinq langues). Reste : « Réglages » de RG-SOR-11 (nom, amis alertés, lien : seuls les SMS sont réglables), lien connu seulement après un envoi reçu par le serveur, essais, essai sur un vrai téléphone. Flutter absent : `flutter analyze` et `flutter test` non lancés ici (workflow « AppVerification »). Fait aussi : « Paramètres de cette sortie » change le nom de l'aventure (en plus des amis alertés). Reste : réglage du lien pour une sortie (aucun champ d'API, voir [D-63](../../07-decisions.md#d-63)).
- Fait (2026-12-19) : « Réglages » de la sortie (Paramètres de cette sortie) : lien de l'aventure affiché, copié, remplacé (confirmation, l'ancien est coupé) ou désactivé/réactivé par `PATCH /v1/navigations/{id}` `lienPublic` (RG-SOR-11, RG-PAR-04, D-63), cinq langues ; essai `navigation_reel_widget_test.dart`.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
