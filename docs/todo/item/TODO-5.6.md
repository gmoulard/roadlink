# TODO-5.6 — « Tout va bien » (RG-SOR-05)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-5
- **Dépend de** : TODO-5.5, TODO-4.3

## Références

Citées dans le texte de l'action : RG-PRM-01, RG-SOR-05, RG-SOR-06.

## Objectif

« Tout va bien » ([RG-SOR-05](../../02-regles-metier.md#rg-sor-05)).

## Critères d'acceptation

À préciser : l'ancien format de cette action ne donnait pas de critères d'acceptation.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19) : bouton « Tout va bien » en fil jaune en tête des boutons de la sortie en cours, sans confirmation, événement `tout_va_bien` avec l'heure et le point (`Conduite.toutVaBien`), textes des cinq langues. Reste : SMS quand le voyageur l'a activé (RG-PRM-01, avec TODO-5.13), phrases de RG-SOR-06 ; essai sur un vrai téléphone.
- Fait (2026-12-19) : SMS « Tout va bien » (type `tout_va_bien`, clé `toutVaBien`, désactivé par défaut) envoyé aux amis quand le réglage du compte est activé (RG-PRM-01, RG-SOR-05), cinq langues ; essai `sms_test.dart`.

## Compte rendu

2026-12-25 : bouton retiré de la sortie en cours ([D-86](../../07-decisions.md#d-86), TODO-5.25) ; l'envoi reste par la réponse à la question de la veille.

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
