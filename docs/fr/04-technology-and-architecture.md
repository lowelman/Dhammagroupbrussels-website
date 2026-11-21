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

## Docker pour le développement local
Pour le développement WordPress en local, **deux conteneurs** sont le meilleur choix :
1. **WordPress** (PHP + serveur web)
2. **Base de données** (MariaDB ou MySQL)

Pourquoi deux : la base de données et l'application sont des éléments distincts. On peut mettre à jour ou remplacer le conteneur WordPress sans perdre de données, et c'est ainsi que les images officielles sont conçues. Un outil comme *docker compose* les démarre ensemble.

Lowie mettra cela en place lui-même, étape par étape, quand nous commencerons à construire.

## Questions techniques ouvertes
Voir [06 – Questions ouvertes](06-open-questions.md) : hébergement, accès administrateur, quel plugin multilingue est installé, le « Tableau de Pascal », le Google Calendar de Thu Huong.
