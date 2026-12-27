# TODO-5.28 — Vitesse instantanée et route rejetées sur certains Android

- **Section du TODO** : 5. Application mobile
- **Lot** : LOT-22
- **Dépend de** : aucune
- **Bloqué par** : décision de l'utilisateur ([Q-97](../../06-questions-ouvertes.md#q-97))

## Objectif

NautiLink corrige un défaut : en navigation, le filtre de vitesse rejette les mesures du GPS sur plusieurs Android. Roadlink a le même filtre. La correction n'est demandée que pour NautiLink : rien n'est à coder ici avant la réponse à Q-97.

## Constats (lecture du code, 2026-12-27, aucun essai sur téléphone)

- `app/lib/reel/filtre_vitesse.dart` : une mesure dont l'incertitude de vitesse dépasse 0,5 m/s (`precisionMaxVitesse`) est écartée en entier, et le calcul de secours par les positions n'est pas fait. Cause probable du défaut, non confirmée.
- Ce filtre sert à l'aiguille instantanée de « Vitesse » (`instrument_vitesse.dart`, [RG-VIT-09](../../02-regles-metier.md#rg-vit-09)) et au trait de direction de « Carte » (`carte_cap.dart`, [RG-SOR-15](../../02-regles-metier.md#rg-sor-15)). Sans mesure retenue depuis 15 s : aiguille à zéro, pas de trait.
- `app/lib/reel/vitesse_marche.dart` (moyennes, maximum, historique, [RG-VIT-10](../../02-regles-metier.md#rg-vit-10)) : seuil différent, 1 m/s ; au-delà, seule la vitesse du GPS est ignorée et la distance vient des positions.
- Autre cas relevé par NautiLink : un téléphone Redmi donne une vitesse fausse avec de bonnes positions. Ici, une vitesse fausse annoncée avec moins de 1 m/s d'incertitude fausserait aussi les moyennes et le maximum.

## Critères d'acceptation

À écrire selon la réponse à Q-97. Au minimum : sur un téléphone Android touché, en mouvement, « Vitesse » affiche une vitesse instantanée et « Carte » le trait de direction ; `flutter analyze` et `flutter test` sans erreur.

## Compte rendu

Rien de fait dans le code.
