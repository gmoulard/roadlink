# TODO-5.16 — Veille : détection de l'immobilité, question « Tout va bien ? », alerte sans réponse (RG-VEI-01 à RG-VEI-06)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-6
- **Dépend de** : TODO-1.3, TODO-2.5, TODO-3.2, TODO-4.9. [!] débloquée : un point reçu lève l'alerte, règle écrite gardée ([D-62](../../07-decisions.md#d-62))

## Références

Citées dans le texte de l'action : D-62, RG-VEI-01, RG-VEI-06.

## Objectif

Veille : détection de l'immobilité, question « Tout va bien ? », alerte sans réponse ([RG-VEI-01](../../02-regles-metier.md#rg-vei-01) à [RG-VEI-06](../../02-regles-metier.md#rg-vei-06)).

## Critères d'acceptation

essayé sur un vrai téléphone, écran éteint et en silencieux ; aucun ami prévenu pendant une pause où le voyageur répond, ni après un retour près du départ.

## Validation humaine attendue

Action reclassée de `[~]` en `[?]` le 2026-12-22 sur demande de l'utilisateur. Les vérifications automatisables n'ont pas été relancées à cette date. Ce qu'une personne doit constater figure dans les critères d'acceptation ci-dessus et dans le texte de l'action (« Objectif », « Notes de l'ancien format ») : à préciser ici (quoi, sur quel appareil, par qui) à la prochaine revue.

## Notes de l'ancien format

- Fait (2026-12-19), sans Flutter sur place (analyse et essais non joués ; le workflow « AppVerification » les lance) : détection de l'immobilité sur les points du logbook (1 heure à moins de 50 m, aucune question à moins de 200 m du départ, retour après chaque nouvelle heure) `ConduiteNavigation.questionVeille`, réglage « Veille » respecté ; boîte « Tout va bien ? » (`veille_reel.dart`) avec « Tout va bien », « Je suis rentré » et « SOS », vibration et son toutes les 2 minutes, 10 minutes pour répondre ; sans réponse, événement `ne_repond_pas` envoyé au serveur (TODO-4.9). Essai `navigation_reel_test.dart` (veille). Reste : sonner et afficher la question téléphone verrouillé ou application fermée (notification locale, alarme : TODO-2.5, aucun paquet ajouté sans pouvoir construire), détection par l'activité du téléphone pour ménager la batterie, [D-62](../../07-decisions.md#d-62), essais sur un vrai téléphone.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».
