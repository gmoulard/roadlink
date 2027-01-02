# Roadlink — Questions ouvertes et études

Tout ce qui n'est pas encore décidé est ici, et seulement ici. Chaque question a un identifiant `Q-nn` stable, cité par les autres documents.

- **Priorité** : *bloquant* (à trancher avant de développer la fonction concernée), *lancement* (avant la mise en service), *plus tard*.
- **Proposition** : choix suggéré, **non validé**. Ne pas le développer tant que le porteur du projet ne l'a pas confirmé.
- Quand une question est tranchée : ajouter une décision dans [07-decisions.md](07-decisions.md), reporter la règle dans [02-regles-metier.md](02-regles-metier.md) et les autres documents, puis supprimer la question d'ici. Son identifiant n'est pas réutilisé.

## <a id="q-87"></a>Q-87 — Rappel du 112 après un SOS quand l'opérateur du téléphone est inconnu

- Priorité : lancement.
- Question : [RG-SOS-04](02-regles-metier.md#rg-sos-04) ajoute « Le 112 passe par le réseau de tous les opérateurs. » quand l'opérateur du téléphone n'a pas de couverture pour les appels au point du SOS. Avec « Je ne sais pas » ou rien de réglé, la règle ne dit pas quand l'écrire ([D-36](07-decisions.md#d-36)).
- Proposition (non validée) : écrire la phrase quand aucun des quatre opérateurs n'a de couverture pour les appels au point du SOS. Autre choix : toujours l'écrire quand l'opérateur est inconnu.

## <a id="q-88"></a>Q-88 — Plafonds du relais de tuiles partagés avec NautiLink

- Priorité : lancement ([RG-CAR-05](02-regles-metier.md#rg-car-05), [D-74](07-decisions.md#d-74)).
- Question : le relais (NL-D-424) plafonne les téléchargements vers OpenStreetMap à 60 par minute et 2 000 par jour, pour tout le serveur, NautiLink et Roadlink ensemble. Faut-il un plafond distinct pour Roadlink, une application connue du relais (en-tête d'identification), ou laisser tel quel ? Au-delà, le relais répond 503 et l'application passe en secours direct.
- Proposition (non validée) : ne rien changer au serveur pour l'essai ; mesurer la part de Roadlink avant de décider. Tout ajout serveur reste compatible avec NautiLink ([RG-APP-05](02-regles-metier.md#rg-app-05)).

## <a id="q-89"></a>Q-89 — Secours direct : identification de Roadlink auprès d'OpenStreetMap

- Priorité : lancement ([RG-CAR-05](02-regles-metier.md#rg-car-05)).
- Question : en secours direct, l'application s'identifie par `Roadlink/1.0 (+https://nautilink.org; flutter_map (org.moulard.roadlink))`. Quel contact ou quelle adresse de site faut-il y mettre, et le secours direct est-il voulu pour Roadlink (une application de plus qui s'adresse à OpenStreetMap) ?
- Proposition (non validée) : garder le secours, avec l'adresse du site de Roadlink dès qu'il existe.

## <a id="q-92"></a>Q-92 — Plan IGN : direct ou par un relais du serveur

- Priorité : plus tard ([RG-CAR-04](02-regles-metier.md#rg-car-04), [D-71](07-decisions.md#d-71)).
- Question : le relais de tuiles du serveur commun ne sert que le fond OpenStreetMap ([RG-CAR-05](02-regles-metier.md#rg-car-05)), pas le plan IGN. L'application demande-t-elle l'IGN directement, ou le serveur ajoute-t-il un relais (changement à faire dans NautiLink) ?
- Proposition (non validée) : IGN en direct, avec le cache de l'application ; rien n'est ajouté tant que ce n'est pas tranché.

## <a id="q-93"></a>Q-93 — Cartes de suivi : « Ma position », couverture de l'opérateur, point choisi

- Priorité : plus tard ([RG-CAR-07](02-regles-metier.md#rg-car-07), [D-76](07-decisions.md#d-76)).
- Question : sur la carte en plein écran d'une sortie (suivi d'un ami, détail, récapitulatif), NautiLink ajoute trois éléments que Roadlink n'a pas : le bouton « Ma position » (carte pleine page de la position du téléphone), la couverture de l'opérateur du téléphone d'après les cartes de l'Arcep avec sa légende et son trimestre (NL-RG-NAV-58), et un point choisi au toucher avec la couverture de chaque réseau (NL-D-391). Roadlink garde sa couche de couverture simple et son bouton « Couverture ». Faut-il les reprendre ? Même question pour la carte de choix d'une position ou d'une destination, absente de Roadlink.
- Proposition (non validée) : reprendre « Ma position » et la couverture de l'opérateur ; ne pas reprendre le choix d'une position ni d'une destination (pas d'écran correspondant à terre).

## <a id="q-95"></a>Q-95 — Public cible, adresse de la politique de confidentialité et de suppression de compte, e-mail public

- Priorité : lancement.
- Question : pour saisir les déclarations de Google Play ([declarations-play](etudes/declarations-play.md) §§ 2, 6, 7, 8), il faut trancher quatre points : (1) l'âge minimum du public cible ; (2) l'adresse Web de la politique de confidentialité ; (3) l'adresse Web où demander la suppression du compte, que Google exige en plus de la suppression dans l'application ; (4) l'e-mail public de l'éditeur, aussi « à compléter » dans la [politique](textes/confidentialite.md).
- Proposition (non validée) : (1) 18 ans et plus ; (2) provisoirement la page GitHub de [confidentialite](textes/confidentialite.md), puis une page du site de présentation ; (3) une page du site qui explique la suppression dans l'application (« Supprimer mon compte ») et donne l'e-mail du (4) ; (4) à fournir par l'utilisateur.

## <a id="q-96"></a>Q-96 — Mignons propres à la terre

- Priorité : plus tard ([RG-APP-10](02-regles-metier.md#rg-app-10), [D-82](07-decisions.md#d-82)).
- Question : Roadlink garde-t-il les 14 mignons marins de NautiLink, ou prend-il 10 mignons terrestres, à choisir sur la planche `docs/etudes/mignons.html` du dépôt NautiLink (NL-D-21dec26-09:24-38) ?
- Proposition (non validée) : garder les mêmes tant que les 10 terrestres ne sont pas choisis.

## <a id="q-99"></a>Q-99 — « En pause » : jusqu'à quelle distance est-on au même endroit ?

- Priorité : avant la mise en production de la page de suivi ([RG-SOR-06](02-regles-metier.md#rg-sor-06), [TODO-6.1](todo/item/TODO-6.1.md)).
- Question : « En pause » s'affiche quand les points restent au même endroit, sans distance écrite.
- Proposition (non validée) : 50 mètres, comme la question « Tout va bien ? » ([RG-VEI-02](02-regles-metier.md#rg-vei-02)) ; la page de suivi l'utilise en attendant.

## <a id="q-100"></a>Q-100 — Book sur le Web : statistiques, carte générale, dénivelé

- Priorité : plus tard ([D-57](07-decisions.md#d-57), [TODO-6.2](todo/item/TODO-6.2.md)).
- Question : [D-57](07-decisions.md#d-57) donne au Web la liste des sorties. Faut-il y ajouter les statistiques ([RG-BOK-03](02-regles-metier.md#rg-bok-03)), la carte générale ([RG-BOK-02](02-regles-metier.md#rg-bok-02)) et le dénivelé ([RG-BOK-04](02-regles-metier.md#rg-bok-04)) ?
- Proposition (non validée) : les garder dans l'application pour la première version du Web.

## <a id="q-101"></a>Q-101 — Page de suivi : couverture quand l'opérateur du voyageur est inconnu

- Priorité : avant la mise en production de la page de suivi ([RG-SOR-06](02-regles-metier.md#rg-sor-06), [D-36](07-decisions.md#d-36), [TODO-6.4](todo/item/TODO-6.4.md)).
- Question : que montrer sous « Pas de réseau » et sur la carte quand le téléphone n'a pas d'opérateur réglé, ou pour les autres voyageurs d'une sortie à plusieurs ?
- Proposition (non validée) : ni ligne ni couche ; c'est ce que fait la page en attendant. Autres choix : une ligne seulement quand les quatre opérateurs de métropole donnent le même résultat ; ou Orange par défaut, comme la carte de NautiLink (NL-D-391).
