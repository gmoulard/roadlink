# TODO

Feuille de route de Roadlink, dans l'ordre de construction. Les identifiants `RG-…` renvoient aux [règles métier](../02-regles-metier.md), les `Q-nn` aux [questions ouvertes](../06-questions-ouvertes.md), les `D-nn` au [journal des décisions](../07-decisions.md).

États : `[ ]` à faire ; `[~]` en cours (fait en partie, ou une vérification automatisable n'est pas encore passée) ; `[?]` à valider par une personne (tout ce qui est automatisable est passé, il reste un constat humain, décrit dans « Validation humaine attendue » de la fiche : ces actions sont déplacées dans [Actions à valider](Todo-a-valider.md) et passent dans [Actions réalisées](Todo-done.md) en `[x]` une fois le constat fait) ; `[!]` bloqué (attend une décision, un accès ou un matériel : la raison est dite) ; `[x]` réalisé et validé. Une action ouverte dit de quoi elle dépend et ses critères d'acceptation ; elle n'est cochée `[x]` qu'une fois ses critères constatés, puis déplacée dans [Actions réalisées](Todo-done.md). Chaque action ouverte tient sur une ligne ; son détail et ses critères d'acceptation sont dans sa fiche `item/<identifiant>.md` (`h` à la place de `:` dans le nom du fichier). Les actions `[~]` d'avant le 2026-12-22 peuvent encore attendre un constat humain : elles passent en `[?]` quand on les revoit.

## Lots

Groupes d'actions cohérents, réalisés l'un après l'autre. Une action = un commit poussé. Un lot de décisions rend les questions à poser : il ne tranche rien.

| Lot | Titre | Actions | Dépend de | État |
|-----|-------|---------|-----------|------|
| LOT-1 | Dépôt, spécification et feuille de route | TODO-0.1, TODO-0.2, TODO-0.3, TODO-2.1 | aucun | [x] |
| LOT-2 | Décisions avant le code | TODO-1.1, TODO-1.2, TODO-1.3, TODO-1.4, TODO-1.5 | LOT-1 | [x] |
| LOT-3 | Application : copie de NautiLink, nom et thème | TODO-3.1, TODO-5.1, TODO-5.2, TODO-5.3, TODO-2.7, TODO-5.18 | LOT-1 | [?] |
| LOT-4 | Serveur commun : l'application dans l'API | TODO-4.1, TODO-4.2, TODO-4.3, TODO-4.4 | LOT-1 ; accord de l'utilisateur pour la mise en service | [~] TODO-4.3 en branche NautiLink ; TODO-4.4 débloqué (TODO-1.3 tranché) |
| LOT-5 | Partir, rassurer, rentrer | TODO-5.4, TODO-5.5, TODO-5.6, TODO-5.7, TODO-5.21 | LOT-2, LOT-3, LOT-4 | [~] 5.5, 5.6, 5.7 en partie ; 5.21 : météo débloquée (D-64) |
| LOT-6 | SOS à terre et veille | TODO-2.5, TODO-3.2, TODO-4.9, TODO-5.8, TODO-5.16 | LOT-2, LOT-4 | [~] essais sur téléphone à faire |
| LOT-7 | Logbook, book et page de suivi | TODO-4.5, TODO-4.7, TODO-5.9, TODO-5.10, TODO-6.1, TODO-6.2 | LOT-5 | [~] 6.1 et 6.2 codées sur nautilink `claude/keen-turing-splpca`, à fusionner ; 4.7 débloquée (D-67) ; 5.10 : carte générale débloquée (D-65) |
| LOT-8 | Vitesse et cap, amis, paramètres, abonnement | TODO-4.6, TODO-5.11, TODO-5.12, TODO-5.13, TODO-5.14 | LOT-5 | [~] 5.11 bloquée (D-45) |
| LOT-9 | Première version à essayer sur un téléphone | TODO-3.5, TODO-8.1, TODO-8.2, TODO-8.3 | LOT-5, LOT-6 | [~] 8.2 : essais sur téléphone |
| LOT-10 | Aventure à plusieurs | TODO-3.3, TODO-4.8, TODO-5.15 | LOT-7 | [~] reste : inviter un ami sans compte, écran « Rejoindre » |
| LOT-11 | Marque, site et publication | TODO-2.2, TODO-2.3, TODO-2.4, TODO-3.4, TODO-6.3, TODO-6.5, TODO-8.4, TODO-8.5, TODO-8.6, TODO-8.7 | LOT-8, LOT-9 | [~] reste à faire par l'utilisateur (INPI, stores, altitude) |
| LOT-12 | Évolutions futures | TODO-9.1, TODO-9.2, TODO-9.3 | LOT-11 | [~] études faites ; décisions D-71 à D-73 |
| LOT-13 | Couverture du réseau mobile à terre : alertes, page de suivi, application | TODO-2.6, TODO-1.6, TODO-4.10, TODO-5.17, TODO-6.4 | NL-LOT-53, NL-LOT-54 (dépôt NautiLink) ; TODO-4.4, TODO-5.5, TODO-6.1 | [~] 6.4 codée sur nautilink `claude/keen-turing-splpca`, à fusionner |
| LOT-14 | Application mobile : couverture réseau et carte de la sortie | TODO-5.19, TODO-5.20, TODO-5.22 | aucun | [?] |
| LOT-15 | Connexion par Google et par Apple sur Android | TODO-8.8 | LOT-9 | [~] essai sur téléphone à faire |
| LOT-16 | Demande du 2026-12-24 : photos enregistrées dans la galerie | TODO-5.23 | aucun | [?] |
| LOT-17 | Demande du 2026-12-25 : « Instruments » (carte et vitesse) | TODO-5.24 | aucun | [?] |
| LOT-18 | Demande du 2026-12-25 : plus de bouton « Tout va bien » sur la sortie en cours | TODO-5.25 | aucun | [?] |
| LOT-19 | Reprendre une sortie de la liste et la redémarrer | TODO-5.26 | aucun | [?] |
| LOT-20 | Demande du 2026-12-25 : textes publics sans « Tout va bien » | TODO-6.7 | aucun | [?] |
| LOT-21 | « Photo » : filmer une vidéo ou choisir un média du téléphone | TODO-5.27 | décision commune avec NautiLink | [!] |
| LOT-22 | Vitesse instantanée et route rejetées sur certains Android | TODO-5.28 | aucun | [?] |
| LOT-23 | Cartes en mode nuit (demande du 2026-12-27) | TODO-5.29 | aucun | [?] |
| LOT-24 | Vitesse et route du GPS sans lissage (demande du 2026-12-27) | TODO-5.30 | aucun | [?] |

## 0. Dépôt

Tout est réalisé : voir [Actions réalisées](Todo-done.md).

## 1. Décisions

Critères d'acceptation communs : choix de l'utilisateur tracé en `D-nn`, règle écrite dans les règles métier, question retirée des questions ouvertes.


## 2. Études




## 3. Préparation et maquettes


## 4. Serveur commun (dépôt NautiLink)

Critères d'acceptation communs : travail sur une branche du dépôt NautiLink ; essais existants du serveur verts sans être modifiés ; un essai qui vérifie que NautiLink n'a pas changé ; `openapi.yaml` à jour ; mise en service seulement avec l'accord de l'utilisateur ([D-25](../07-decisions.md#d-25)). Constats : [étude](../etudes/api-commune.md).



## 5. Application mobile

Critères d'acceptation communs : `flutter analyze` et `flutter test` sans erreur ; textes dans les cinq langues ; écran conforme à sa maquette.

- [!] **[TODO-5.11](item/TODO-5.11.md)**: Bloqué : bouton « Vitesse et cap » retiré de la sortie en cours à la demande de l'utilisateur ([D-45](../07-decisions.md#d-45)) ; à reprendre seulement s'il le redemande. Dépend de : TODO-5.5. Bloqué par : voir la fiche.
- [!] **[TODO-5.27](item/TODO-5.27.md)**: « Photo » d'un moment : filmer une vidéo ou choisir un média déjà sur le téléphone. Dépend de : décision commune avec NautiLink sur la vidéo. Bloqué par : voir la fiche.





## 6. Web

- [~] **[TODO-6.1](item/TODO-6.1.md)**: Page de suivi ([RG-WEB-01](../02-regles-metier.md#rg-web-01) à [RG-WEB-03](../02-regles-metier.md#rg-web-03)). Code sur la branche `claude/keen-turing-splpca` de NautiLink, à fusionner avec l'accord de l'utilisateur. Dépend de : TODO-4.5.
- [~] **[TODO-6.2](item/TODO-6.2.md)**: Book, amis et paramètres sur le Web, aux couleurs de Roadlink. Code sur la branche `claude/keen-turing-splpca` de NautiLink, à fusionner avec l'accord de l'utilisateur. Dépend de : TODO-6.1 ; périmètre : [D-57](../07-decisions.md#d-57).

- [~] **[TODO-6.4](item/TODO-6.4.md)**: Page de suivi : ligne de couverture sous « Pas de réseau » ([RG-SOR-06](../02-regles-metier.md#rg-sor-06), [D-36](../07-decisions.md#d-36)) … Dépend de : TODO-6.1, NL-TODO-6.61. Code sur la branche `claude/keen-turing-splpca` de NautiLink, à fusionner avec l'accord de l'utilisateur ; opérateur inconnu : [Q-101](../06-questions-ouvertes.md#q-101).


## 8. Essais et publication

- [ ] **[TODO-8.2](item/TODO-8.2.md)**: Essais réels sur iPhone et Android : une marche, une sortie à vélo, un trajet en train ; batterie mesurée sur 4 heures. Dépend de : TODO-8.1.
- [~] **[TODO-8.8](item/TODO-8.8.md)**: Connexion par Google et par Apple sur Android. Dépend de : TODO-8.1. Fait (2026-12-22) : secrets de signature, variables `ROADLINK_GOOGLE_SERVEUR` et `ROADLINK_APPLE_SERVICE`, clients OAuth Android pour l'APK et pour Google Play. Reste : essai sur un téléphone Android (Google, puis Apple), écran de consentement hors mode « Test », URL de retour Apple.

## 9. Évolutions futures

