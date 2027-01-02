# TODO-6.2 — Book, amis et paramètres sur le Web, aux couleurs de Roadlink

- **Section du TODO** : 6. Web
- **Lot** : LOT-7
- **Dépend de** : TODO-6.1 ; périmètre : [D-57](../../07-decisions.md#d-57)

## Références

Citées dans le texte de l'action : D-57.

## Objectif

Book, amis et paramètres sur le Web, aux couleurs de Roadlink.

## Critères d'acceptation

Tirés de [D-57](../../07-decisions.md#d-57) et des règles :

- la liste des sorties, les siennes et celles des voyageurs suivis, avec les titres de [RG-APP-09](../../02-regles-metier.md#rg-app-09) ; aucune navigation de NautiLink ([RG-APP-08](../../02-regles-metier.md#rg-app-08)) ; chaque sortie ouvre la page de suivi ;
- les amis : ajouter, modifier, inviter, retirer l'accès avec effet immédiat, supprimer ([RG-PAR-01](../../02-regles-metier.md#rg-par-01)) ;
- les réglages du compte de [RG-PRM-01](../../02-regles-metier.md#rg-prm-01), communs à NautiLink ([RG-PRM-02](../../02-regles-metier.md#rg-prm-02)) ; ceux du téléphone restent dans l'application ;
- nom, couleurs et textes de Roadlink, connexion et erreurs comprises ([RG-WEB-02](../../02-regles-metier.md#rg-web-02)), cinq langues, lisible sur un petit téléphone ;
- aucun départ ([RG-WEB-04](../../02-regles-metier.md#rg-web-04), TS-WEB-02) ;
- aucun compte ne lit ni ne change ce qui est à un autre ; pages absentes des moteurs de recherche.

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».

### 2027-01-02

Code dans NautiLink, branche `claude/keen-turing-splpca`, commit `a51dc2af` (serveur 0.26.0) : `server/web_roadlink.go`, gabarits `roadlink-*.html`, adresse `<serveur>/roadlink/`. Pas encore sur `main`, donc pas en production ([D-25](../../07-decisions.md#d-25)).

Les six critères sont constatés :

- essais Go avec PostgreSQL (`TestPagesRoadlink`) : accès entre comptes, requête d'un autre site refusée, échappement du HTML, mots de la mer et départ absents, retrait d'accès, réglages enregistrés, types, langues, déconnexion, suppression du compte ;
- Chromium à 320 px de large, clair en français et sombre en allemand : pas de défilement horizontal, aucune zone à toucher de moins de 44 px.

Limites :

- « Mot de passe oublié ? », la page d'un lien d'invitation et l'e-mail d'invitation restent ceux de NautiLink ;
- pas de création de compte sur ces pages : elle se fait dans l'application ;
- statistiques, carte générale et dénivelé du book : [Q-100](../../06-questions-ouvertes.md#q-100).

Reste : fusion sur `main` de NautiLink par l'utilisateur, puis un constat avec un vrai compte.
