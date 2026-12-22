# TODO-5.19 — « Couverture réseau » dans le menu ⋮ de l'accueil, vers la carte publique de l'Application web (RG-CAR-03, D-46)

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-14
- **Dépend de** : aucune

## Références

Citées dans le texte de l'action : D-46, RG-CAR-03.

## Objectif

« Couverture réseau » dans le menu ⋮ de l'accueil, vers la carte publique de l'Application web ([RG-CAR-03](../../02-regles-metier.md#rg-car-03), [D-46](../../07-decisions.md#d-46)). Fait dans `app/lib/screens/home.dart` et les cinq fichiers `.arb`. Dépend de la page `/couverture` du serveur (NL-TODO-6.78).

## Critères d'acceptation

`flutter analyze` et `flutter test` verts ; l'entrée ouvre la carte sur un vrai téléphone.

## Validation humaine attendue

Sur un vrai téléphone : ouvrir le menu ⋮ de l'accueil, toucher « Couverture réseau » (entre « Alertes SOS » et « Assistance ») ; la carte publique de couverture de l'Application web s'ouvre dans le navigateur Internet. À faire une fois la page `/couverture` du serveur en ligne (NL-TODO-6.78).

## Compte rendu

Fiche créée le 2026-12-22 par migration du TODO à l'ancien format (note technique de gestion, §5.2) : l'état de l'action est dans la ligne du [TODO](../TODO.md) ; le texte d'origine de l'action est repris tel quel dans « Objectif ».

Constat du 2026-12-22 : l'action était déjà réalisée par le commit 3016e69 (2026-12-17) : entrée `couverture` du menu ⋮ de `app/lib/screens/home.dart` (icône `signal_cellular_alt`, avant « Assistance »), ouvrant `$kWebUrl/couverture` (`carteCouvertureUrl`) dans le navigateur Internet ; clé `menuCoverage` dans les cinq `.arb` (fr « Couverture réseau », en, de, es, it) ; test `app/test/reel_widget_test.dart` (entrée présente dans le menu). Aucun changement de code ni de version ici. `python outils/verifier-docs.py` : sans erreur. `flutter analyze` et `flutter test` non lancés (Flutter absent de ce poste) : le workflow « AppVerification » les lance à l'envoi. Reste : ces deux vérifications, le constat sur téléphone ci-dessus, et la page `/couverture` du serveur.
