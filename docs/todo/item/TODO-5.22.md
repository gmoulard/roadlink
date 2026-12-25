# TODO-5.22 — Agrandir le petit personnage qui bouge sur l'écran : le rendre 2 fois plus grand

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-14
- **Dépend de** : aucune

## Références

Aucune règle ni décision citée pour l'instant.

## Objectif

Demande de l'utilisateur du 2026-12-22 : « le mignon doit être 2 fois plus grand », précisé en « le petit perso qui bouge sur l'écran », puis : les « mignions » ont été identifiés dans NautiLink, les mêmes doivent exister dans Roadlink. C'est la même demande que l'action `TODO-22dec26-10:45-383` du dépôt NautiLink (« Miniature (« mignion ») plus grande », ×2 sur mobile) : l'élément et sa taille d'origine se lisent dans cette fiche et dans le code de NautiLink, puis la même chose est faite dans `app/` (code repris de NautiLink, [RG-APP-06](../../02-regles-metier.md#rg-app-06)).

Dans Roadlink, aucun terme « mignon », « miniature » ou « personnage » n'existe dans les documents ni dans `app/lib` : si l'élément n'est pas encore repris de NautiLink, le reprendre à la même taille ×2. Confirmé par l'utilisateur le 2026-12-22 : il s'agit bien du petit personnage qui bouge sur l'écran (et non des vignettes de photos que la fiche de NautiLink, non commitée, supposait). Retrouver ce personnage dans le code de NautiLink avant de coder. Ne pas inventer ; un écart de comportement avec NautiLink va dans `06-questions-ouvertes.md`. Pas d'Application web dans Roadlink : seul le ×2 du mobile s'applique ; le ×4 du Web reste côté NautiLink.

Précision de l'utilisateur (2026-12-22) : les « mignions » de Roadlink doivent avoir la même taille que ceux de NautiLink, une fois agrandis (×2 sur mobile). La taille se règle donc sur celle de l'application NautiLink (même valeur dans le code), pas sur la taille actuelle de Roadlink.

## Critères d'acceptation

Les « mignions » ont la même taille que dans l'application mobile NautiLink (agrandie ×2), sans être coupés ni gêner les autres éléments, sur un petit et un grand téléphone ; `flutter analyze` et `flutter test` verts.

## Validation humaine attendue

Sur un petit et un grand téléphone (Android et iPhone), APK ou IPA de la version 0.4.0 :

- le mignon a la même taille que dans NautiLink, n'est pas coupé et ne passe sur aucun bouton (accueil, sortie en cours avec « SOS », carte, « Paramètres ») ;
- un toucher passe au suivant ; « Mignon » décoché dans « Paramètres » le fait disparaître, aussi dans NautiLink ;
- confirmer que ce sont bien les mignons marins qui sont voulus ([Q-96](../../06-questions-ouvertes.md#q-96)).

## Compte rendu

Fiche créée le 2026-12-22 à la demande de l'utilisateur.

Réalisé le 2026-12-24 (application 0.4.0, [D-82](../../07-decisions.md#d-82)) : calque et 14 dessins repris de NautiLink (`app/lib/screens/mignon.dart`, `app/assets/mignons/`), case « Mignon » dans « Paramètres » (champ `mignon` du compte, déjà connu du serveur commun 0.3.0 : aucun changement du serveur). Détails repris de NautiLink : mode nuit en rouge, immobile quand le téléphone demande moins d'animations, absent quand aucune place n'est libre.

Vérifié : `flutter analyze` sans problème, `flutter test` vert (dont `test/mignon_test.dart`), `python3 outils/verifier-docs.py`. Pas essayé sur un téléphone.
