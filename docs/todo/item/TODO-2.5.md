# TODO-2.5 — Veille : faire sonner un téléphone en silencieux ou en veille, sur Android et sur iPhone (où Apple réserve ce droit à certaines applications), et détecter l'immobilité sans vider la batterie …

- **Section du TODO** : 2. Études
- **Lot** : LOT-6
- **Dépend de** : aucune. Fait (2026-12-17) : étude [veille-telephone](../../etudes/veille-telephone.md), décision [D-50](../../07-decisions.md#d-50). Fait aussi (2026-12-19) : setAlarmClock relu (part en Doze, permission `SCHEDULE_EXACT_ALARM`). Reste : relire « Ne pas déranger », Time Sensitive, CMMotionActivity et géorepérage ; sonnerie en silencieux tranchée ([D-50](../../07-decisions.md#d-50)) : notification normale ; essais sur téléphones

## Références

Citées dans le texte de l'action : D-50, RG-VEI-02.

## Objectif

Veille : faire sonner un téléphone en silencieux ou en veille, sur Android et sur iPhone (où Apple réserve ce droit à certaines applications), et détecter l'immobilité sans vider la batterie ([RG-VEI-02](../../02-regles-metier.md#rg-vei-02)).

## Critères d'acceptation

règles d'Apple et de Google lues et citées ; ce qui sonne vraiment, et dans quel cas rien ne sonne, écrit dans une étude.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
