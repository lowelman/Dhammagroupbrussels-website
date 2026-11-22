# 04 – Technologie et architecture

> Statut : **exploration**. Rien n'est décidé, sauf ce qui figure dans [05 – Décisions](05-decisions.md).

## Pouvons-nous rester sur WordPress ?
**Oui – recommandé.** WordPress peut faire tout ce dont nous avons besoin. Les problèmes actuels viennent de l'ancien thème et de la façon dont le contenu est organisé (agenda tapé à la main, Google Forms), pas de WordPress lui-même.

Pourquoi WordPress convient :
- Des bénévoles non techniques peuvent modifier eux-mêmes les pages et les événements (exigence R18).
- Le contenu existant, les URL et le référencement Google peuvent être conservés et améliorés.
- Large choix de plugins (extensions) pour les agendas, les réservations, les paiements et les traductions.
- Hébergement bon marché ; beaucoup de gens le connaissent.

Alternatives envisagées (déconseillées pour l'instant) :
- **Site sur mesure** (p. ex. un framework JavaScript moderne) : liberté maximale, mais chaque modification demande un développeur → trop dépendant d'une seule personne.
- **Site statique + plateforme de réservation externe** (p. ex. Eventbrite) : rapide et bon marché, mais les bénévoles ne peuvent pas facilement modifier le contenu, et les plateformes externes prennent des frais et limitent le processus d'approbation.

## Briques (proposition)
| Besoin | Option(s) | Remarques |
|---|---|---|
| Look moderne et responsive | Un thème de blocs léger : Kadence, GeneratePress, Astra ou Twenty Twenty-Five | Remplace le thème Rara. Utilise l'éditeur de blocs de WordPress. |
| Agenda | *The Events Calendar* ou *Events Manager* | Événements structurés (date, lieu, enseignant, langue, prix), vues liste et mois, filtres, export ICS / « ajouter à l'agenda » (R3–R5) |
| Inscription + paiement | 1) *Events Manager Pro* (réservations intégrées à l'agenda) · 2) *WooCommerce* + extension de réservation · 3) plugin de formulaires (*Fluent Forms* / *Gravity Forms*) | À comparer sur : variantes de prix, capacité par catégorie, processus d'approbation, liste d'attente |
| Prestataire de paiement | **Mollie** (belge : Bancontact, Payconiq, cartes, virement) – éventuellement Stripe | Mollie a des plugins pour WooCommerce, Gravity Forms, Fluent Forms, … |
| Multilinguisme | *Polylang* ou *WPML* (celui qui est installé actuellement) | Plus une aide à la traduction par IA / DeepL (p. ex. intégration DeepL dans WPML, ou un plugin séparé) |
| Informations internes pour les bénévoles | Comptes utilisateurs WordPress avec un rôle « bénévole » + champs visibles uniquement pour les utilisateurs connectés | R11 |
| Newsletter | Garder Mailchimp, ajouter un formulaire d'inscription | R14 |
| SEO | *Yoast SEO* ou *Rank Math* | R15 |
| Audio / Dhamma talks | Médiathèque + bloc lecteur audio ou un plugin de podcast | R16 |

## Exigences clés pour les inscriptions (tirées de [03 – Idées](03-ideas.md))
- **Approbation manuelle** des inscriptions par le responsable des inscriptions, rendue aussi automatique que possible (p. ex. un clic sur « approuver » → le participant reçoit automatiquement un lien de paiement + les infos pratiques). Option : approbation automatique pour ceux qui ont déjà fait une retraite.
- **Capacité par catégorie** : p. ex. genre × type de chambre (individuelle / dortoir) × durée (weekend, 8 jours, …). Aujourd'hui, c'est géré dans le « Tableau de Pascal » → à étudier.
- **Variantes de prix** et le modèle du dāna / contribution libre pour l'enseignement.
- **Virement** comme alternative au paiement en ligne.
- Rappel / suivi du nombre d'inscriptions (p. ex. 10 = peu, 15 = ok, 20 = bien).

Ces exigences sont la partie la plus complexe du projet. Le choix du plugin d'inscription en dépendra. Nous testerons donc 2–3 options sur un site de test avant de décider.

## Environnements
- **Développement local** sur l'ordinateur du développeur (avec Docker, voir ci-dessous).
- **Staging / site de test** : une copie du site pour tester les modifications avant leur mise en ligne. Beaucoup d'hébergeurs le proposent.
- **Production** : le site en ligne.

## Construire pendant que le site actuel reste en ligne
**Le nouveau site peut-il être construit avec le même compte existant, pendant que le site actuel reste en ligne jusqu'à ce que le nouveau soit prêt ?**

**Oui.** C'est même la façon de faire habituelle. Important : nous ne construisons **pas dans la même installation WordPress** que le site en ligne, mais dans une **copie séparée** au sein du même compte d'hébergement ou WordPress. Pendant tout ce temps, les visiteurs voient simplement le site actuel.

Méthodes possibles (laquelle est possible dépend du type d'hébergement → voir la question ouverte 5 dans [06 – Questions ouvertes](06-open-questions.md)) :

| Méthode | Comment | Remarques |
|---|---|---|
| **1. Site de staging de l'hébergeur** (préférence) | Beaucoup d'hébergeurs (et WordPress.com à partir de l'abonnement Business) créent en un clic une copie du site sur une adresse de test séparée. Nous y construisons le nouveau site. Au lancement, le staging est « poussé » vers le site en ligne en un clic. | Le plus simple ; la base de données et les fichiers sont transférés en une fois. |
| **2. Deuxième installation WordPress sur un sous-domaine** | P. ex. `nieuw.dhammagroupbrussels.be` sur le même hébergement. Au lancement, le nouveau site est déplacé vers le domaine principal (avec un plugin de migration, p. ex. *Duplicator*, *All-in-One WP Migration* ou *WP Migrate*). | Possible avec presque tous les hébergements. Lors du déplacement, les adresses (URL) dans la base de données doivent être adaptées ; les plugins de migration le font automatiquement. |
| **3. Construire en local (Docker), puis transférer** | D'abord construire sur son propre ordinateur, puis transférer vers le staging ou le sous-domaine avec un plugin de migration pour tester ensemble. | Se combine bien avec 1 ou 2 (voir la phase 4 dans [07 – Méthode de travail](07-way-of-working.md)). |

Déconseillé : construire le nouveau site **dans l'installation en ligne elle-même** (nouveau thème, nouveaux plugins, nouvelles pages à côté des anciennes). Les visiteurs verraient alors des modifications à moitié faites, des plugins pourraient casser le site actuel, et l'ancien et le nouveau contenu se mélangeraient.

Points d'attention :
- **Protéger le site de test** : avec un mot de passe et « demander aux moteurs de recherche de ne pas indexer », pour que Google ne considère pas le site de test comme du contenu dupliqué et que les visiteurs n'y arrivent pas par erreur.
- **Le contenu qui change entre-temps sur l'ancien site** (p. ex. de nouvelles activités dans l'agenda) doit aussi être ajouté au nouveau site. Un accord est nécessaire : un **gel du contenu** sur l'ancien site peu avant le lancement, ou reprendre manuellement les dernières modifications.
- **Tester les paiements** dans le *mode test* du prestataire de paiement (p. ex. Mollie), pour qu'aucun vrai paiement ne soit effectué.
- **Sauvegarde** du site actuel juste avant le lancement, pour pouvoir revenir en arrière si quelque chose se passe mal.
- **Rediriger les anciennes URL** (redirections) vers les nouvelles pages au lancement, pour conserver le référencement sur Google.
- Les plugins ou thèmes avec une **licence** payante sont parfois liés à un seul domaine ; vérifier si la licence fonctionne aussi sur le staging/le sous-domaine.

## Docker pour le développement local
Pour le développement WordPress en local, **deux conteneurs** sont le meilleur choix :
1. **WordPress** (PHP + serveur web)
2. **Base de données** (MariaDB ou MySQL)

Pourquoi deux : la base de données et l'application sont des éléments distincts. On peut mettre à jour ou remplacer le conteneur WordPress sans perdre de données, et c'est ainsi que les images officielles sont conçues. Un outil comme *docker compose* les démarre ensemble.

Lowie mettra cela en place lui-même, étape par étape, quand nous commencerons à construire.

## Questions techniques ouvertes
Voir [06 – Questions ouvertes](06-open-questions.md) : hébergement, accès administrateur, quel plugin multilingue est installé, le « Tableau de Pascal », le Google Calendar de Thu Huong.
