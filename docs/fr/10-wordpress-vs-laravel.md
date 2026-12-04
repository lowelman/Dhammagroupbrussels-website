# 10 – WordPress ou Laravel ?

> Statut : **à discuter** (LH, 2026-12-04). Comparaison pour décider sur quelle plateforme le nouveau site sera construit, avant de commencer la construction.
>
> Point de départ : **si tout ce que nous voulons est possible avec WordPress, la préférence va à WordPress** (voir aussi D5 dans [05 – Décisions](05-decisions.md)). C'est pourquoi cette comparaison mentionne aussi les **limites de WordPress à long terme** : là où cela peut coincer plus tard, et ce que nous pouvons faire alors.

## 1. De quoi s'agit-il ?
| | WordPress | Laravel |
|---|---|---|
| **Type** | Un **CMS** (*content management system*) : un système prêt à l'emploi pour gérer un site web, avec un panneau d'administration, un éditeur, des utilisateurs et des milliers de *plugins* (extensions). | Un **framework** : une boîte à outils pour programmeurs, pour construire soi-même une application web. Il n'y a pas de site, d'éditeur ou de panneau d'administration prêts à l'emploi. |
| **Langage** | PHP | PHP |
| **Qui construit ?** | Surtout **configurer et choisir des plugins**, avec de temps en temps un peu de code propre. | Presque tout est **programmé**. |
| **Comparaison** | Acheter une maison et la rénover. | Faire construire une maison sur un terrain vide. |

Il existe aussi une forme intermédiaire : un CMS construit sur Laravel (p. ex. *Statamic* ou *Twill*), ou Laravel avec un panneau d'administration prêt à l'emploi (p. ex. *Filament*). Cela réduit le travail, mais cela reste un projet sur mesure qui demande un développeur.

## 2. Que doit pouvoir faire le nouveau site, et comment le faire ?
Sur la base des exigences dans [02 – Objectifs et exigences](02-goals-and-requirements.md), [04 – Technologie et architecture](04-technology-and-architecture.md) et [09 – Inscriptions et taux d'occupation](09-registration-and-occupancy.md).

Légende : ✅ possible avec des plugins ou paquets existants · 🟡 possible, mais avec des limites, des compromis ou un peu de code propre · 🔧 doit être (en grande partie) construit nous-mêmes

| Besoin | WordPress | Laravel |
|---|---|---|
| Site moderne et responsive (R1, R2) | ✅ Thème (p. ex. Kadence, GeneratePress) | 🔧 À concevoir et construire nous-mêmes |
| Pages et textes modifiables par des bénévoles sans connaissances techniques (R18) | ✅ Éditeur intégré, le plus grand atout de WordPress | 🟡 Panneau d'administration (p. ex. Filament) ou Statamic. Un éditeur aussi simple que celui de WordPress demande beaucoup de travail. |
| Agenda avec événements structurés, filtres, ICS / « ajouter à l'agenda » (R3–R5, D8) | ✅ *The Events Calendar* ou *Events Manager* | 🔧 À construire nous-mêmes (il existe des paquets pour l'ICS) |
| Multilinguisme FR / NL / EN (/ DE) (R12) | ✅ *Polylang* (déjà utilisé) ou *WPML* | 🟡 Des paquets existent (p. ex. *spatie/laravel-translatable*), mais la gestion des traductions pour les bénévoles doit être construite |
| Paiement en ligne avec Mollie + virement (R7) | ✅ Plugins Mollie pour WooCommerce et les plugins de formulaires | ✅ Paquet Mollie officiel pour Laravel ; le reste (statut des paiements, suivi des virements) à construire nous-mêmes |
| Formulaire d'inscription par événement (R6) | ✅ Plugin de réservation ou de formulaires | 🔧 À construire nous-mêmes |
| Variantes de prix, dāna / contribution libre (R8) | 🟡 Possible avec la plupart des plugins de réservation ; la logique du dāna doit entrer dans ce que le plugin permet | 🔧 À construire nous-mêmes, exactement comme souhaité |
| **Capacité par sexe × type de chambre, par nuit, séjours partiels, attribution des lits** (R9, [09](09-registration-and-occupancy.md)) | 🟡 **Le point faible.** Probablement aucun plugin standard ne peut le faire entièrement (certainement pas « par lit et par nuit », K1c). Solution : un choix de conception plus simple (p. ex. K1a/K2b) ou un petit plugin propre par-dessus le plugin de réservation. | ✅ **Le plus grand atout de Laravel.** Peut être construit exactement sur mesure, avec sa propre base de données pour les lits, les nuits et les catégories. Mais beaucoup de travail. |
| Approbation manuelle en un clic → lien de paiement automatique (R10) | 🟡 Certains plugins de réservation ont une étape d'approbation ; le déroulement exact dépend du plugin | 🔧 À construire nous-mêmes, exactement comme souhaité |
| Détecter les nouveaux + e-mail séparé auquel ils peuvent répondre ([03](03-ideas.md)) | 🟡 Une question dans le formulaire + un e-mail conditionnel est possible avec la plupart des plugins de formulaires et de réservation. La détection via les inscriptions précédentes demande du code propre. | ✅ Facile à construire |
| E-mails de rappel automatiques (retraite, paiement) ([03](03-ideas.md)) | 🟡 Possible avec des plugins (p. ex. des plugins d'automatisation comme *FluentCRM* ou *AutomatorWP*) ou du code propre. Attention : *WP-Cron* (le planificateur intégré) ne tourne que quand il y a des visiteurs → configurer une vraie *tâche cron* sur le serveur. | ✅ Intégré : tâches planifiées (*scheduler*), files d'attente (*queues*) et modèles d'e-mails |
| Informations internes visibles uniquement par les bénévoles (R11) | ✅ Rôles d'utilisateurs (*PublishPress* est déjà installé) | ✅ Authentification et droits intégrés |
| Aperçus pour le coordinateur (occupation par nuit, paiements, export) ([09](09-registration-and-occupancy.md) §5) | 🟡 Aperçus de base dans le plugin ; les aperçus spécifiques demandent du code propre | ✅ Entièrement sur mesure |
| Newsletter (R14) | ✅ Plugin Mailchimp | ✅ Paquet Mailchimp |
| SEO (R15) | ✅ *Yoast SEO* ou *Rank Math* : tout est prêt à l'emploi | 🟡 À gérer nous-mêmes (titres, sitemap, données structurées) : possible, mais rien n'est automatique |
| Bibliothèque et enseignements du Dhamma (R16) | ✅ Le contenu existant reste dans WordPress | 🔧 Tout **migrer** (environ 1 000 pages, audio, fiches de la bibliothèque) vers un nouveau système |
| RGPD et bandeau cookies (R17) | ✅ Plugins | 🟡 À intégrer nous-mêmes |
| Sûr et entretenu (R19) | 🟡 Beaucoup de plugins = beaucoup de mises à jour ; les plugins sont une cible privilégiée des pirates | 🟡 Moins de surface d'attaque, mais chaque mise à jour de Laravel et des paquets doit être faite et testée par un développeur |

**Conclusion du tableau :** presque tout est possible avec WordPress, la plupart des choses même sans programmer. La seule partie vraiment difficile est le **système d'inscription avec l'occupation par nuit et par lit**. C'est exactement là que Laravel est fort, mais ce n'est qu'une partie du site.

## 3. Avantages et inconvénients

### WordPress
**Avantages**
- **Les bénévoles peuvent modifier eux-mêmes** : pages, agenda, textes et photos, sans programmeur (R18). Beaucoup de gens connaissent déjà WordPress.
- **Le site actuel tourne déjà sur WordPress** : environ 1 000 pages, la bibliothèque, l'audio et les URL (importantes pour la position dans Google) sont conservés. Pas de grande migration.
- **Résultats rapides** : la plupart des éléments sont des plugins qu'on installe et qu'on configure.
- **Bon marché** : tourne sur le forfait d'hébergement actuel chez Hetzner. Les plugins payants coûtent généralement de quelques dizaines à quelques centaines d'euros par an.
- **Pas dépendant d'une seule personne** : il y a beaucoup de développeurs et de bénévoles WordPress ; quelqu'un d'autre peut reprendre.
- **SEO, multilinguisme, cookies, sauvegardes** : tout est prêt à l'emploi.

**Inconvénients**
- **Le système d'inscription doit entrer dans ce qu'un plugin peut faire.** Les règles d'occupation complexes (voir [09](09-registration-and-occupancy.md)) demandent des compromis, ou du code propre.
- **Dépendant de plugins d'autres entreprises** : un plugin peut devenir plus cher, disparaître, ou ne plus fonctionner avec un autre plugin après une mise à jour.
- **Entretien et sécurité** : chaque plugin doit rester à jour. Le site actuel montre ce qui arrive quand ce n'est pas le cas (PHP obsolète, mises à jour bloquées).
- **Beaucoup de plugins = site plus lent** et plus de risques de conflits.
- **Plus difficile à tester et à gérer dans Git** : beaucoup de réglages sont stockés dans la base de données, pas dans des fichiers (voir la question 29 dans [06 – Questions ouvertes](06-open-questions.md)).

### Laravel
**Avantages**
- **Entièrement sur mesure** : le système d'inscription peut faire exactement ce que nous voulons (par lit, par nuit, séjours partiels, approbation, nouveaux, aperçus).
- **Fort en automatisation** : tâches planifiées, files d'attente et e-mails sont intégrés.
- **Modèle de données propre** : inscriptions, lits et paiements dans leurs propres tableaux clairs. Facile pour les rapports et l'export.
- **Pas de dépendance à des dizaines de plugins** : moins de surface d'attaque, moins de conflits.
- **Facile à tester et à gérer dans Git** : tout le code et la structure sont dans des fichiers ; fonctionne bien avec Docker.

**Inconvénients**
- **Tout doit être construit** : y compris ce que WordPress offre gratuitement (éditeur, agenda, multilinguisme, SEO, bandeau cookies, médiathèque). C'est des mois de travail.
- **Grande migration** : tout le contenu existant (environ 1 000 pages, bibliothèque, audio) doit être transféré, avec le risque de perdre la position dans Google si les URL changent.
- **Fortement dépendant d'un seul développeur** : chaque nouvelle fonction ou modification (même petite) demande un programmeur. Si cette personne arrête, il est difficile de trouver quelqu'un pour reprendre le travail sur mesure.
- **Les bénévoles peuvent faire moins eux-mêmes** : sauf si on investit beaucoup de temps dans un panneau d'administration convivial.
- **Hébergement plus lourd** : Laravel a besoin entre autres de *Composer*, d'une *tâche cron* pour les tâches planifiées et d'un *queue worker* (un processus qui tourne en permanence). Sur un forfait d'hébergement web ordinaire, cela peut être limité ; souvent il faut un VPS (serveur virtuel propre) ou un service payant (p. ex. *Laravel Forge* ou *Laravel Cloud*) → plus de coûts et plus de gestion.
- **Mises à jour** : environ chaque année sort une nouvelle version majeure de Laravel. Chaque version reçoit environ deux ans de mises à jour de sécurité ; après, un développeur doit mettre le site à niveau.

## 4. Limites de WordPress à long terme
Si nous choisissons WordPress, nous devons connaître ces limites, pour pouvoir les suivre consciemment :

1. **Le système d'inscription peut dépasser les capacités de WordPress.** Si plus tard nous voulons plus que ce qu'un plugin peut faire (p. ex. une attribution automatique des lits par nuit, un compte personnel par participant avec historique, une app, un lien avec la comptabilité), cela devient de plus en plus du sur-mesure par-dessus un plugin qui n'a pas été conçu pour cela.
2. **Dépendance au plugin de réservation choisi.** Les données d'inscription sont stockées dans le format de ce plugin. Passer plus tard à un autre plugin ou un autre système peut être difficile.
3. **La structure de données de WordPress n'est pas faite pour les réservations.** WordPress stocke tout sous forme d'« articles » avec des champs supplémentaires séparés. Pour des aperçus complexes (occupation par nuit, par dortoir, par sexe), cela devient lent et laborieux.
4. **Les coûts peuvent s'accumuler.** Chaque plugin payant a une licence annuelle. Avec 3–5 plugins payants, cela s'additionne.
5. **L'entretien reste nécessaire.** Un site WordPress avec beaucoup de plugins n'est jamais « terminé » : quelqu'un doit suivre les mises à jour, contrôler les sauvegardes et résoudre les problèmes après les mises à jour.
6. **L'automatisation dépend des plugins.** Des règles d'e-mail complexes (« envoyer un rappel 7 jours avant la retraite, uniquement à ceux qui sont approuvés mais n'ont pas encore payé ») peuvent se heurter à ce qu'un plugin permet.

**Comment limiter ces risques ?**
- **Choisir des plugins avec une large base d'utilisateurs** et une équipe de développement active ; le moins de plugins possible.
- **Mettre nos propres adaptations dans un seul plugin propre** (pas dans le thème ni éparpillées sur le site), et le conserver dans Git.
- **Veiller à ce que les données d'inscription soient exportables** (p. ex. CSV), pour pouvoir changer plus tard.
- **Garder la porte ouverte à une solution « hybride »** (voir 5).

## 5. Une voie intermédiaire pour plus tard : hybride
Si le système d'inscription devient trop complexe pour WordPress à l'avenir, il ne faut pas changer tout le site :
- **WordPress reste pour le contenu** : pages, agenda, bibliothèque, audio, SEO, multilinguisme. Les bénévoles continuent à tout modifier eux-mêmes.
- **Seul le système d'inscription devient une application séparée** (p. ex. en Laravel), sur un sous-domaine comme `inschrijven.dhammagroupbrussels.be`. L'agenda dans WordPress renvoie vers le formulaire d'inscription dans cette application.

Ainsi, chaque partie reçoit la plateforme qui lui convient le mieux. Ce n'est nécessaire que si WordPress ne suffit vraiment plus ; ce n'est pas un point de départ.

## 6. Un plugin d'inscription propre ?
> **Préférence provisoire : l'option B** (voir D9 dans [05 – Décisions](05-decisions.md), statut *Proposée*). Cela doit encore être **étudié et discuté davantage** avant de faire un choix définitif. *(LH, 2026-12-04)*

### 6.1 Est-ce difficile, un plugin propre ?
Créer un plugin WordPress simple n'est pas difficile. Le système d'inscription décrit dans [09 – Inscriptions et taux d'occupation](09-registration-and-occupancy.md) est par contre un logiciel conséquent. Difficulté par élément :

| Élément | Difficulté | Pourquoi |
|---|---|---|
| Formulaire d'inscription avec champs et contrôles | 🟢 Facile | Travail standard ; mais attention à la sécurité (contrôler les données saisies, protection contre l'abus du formulaire) |
| Tableaux propres dans la base de données (inscriptions, lits, nuits) | 🟡 Moyen | Bien réfléchir au modèle de données est le travail le plus important ; les erreurs sont difficiles à corriger plus tard |
| **Capacité par sexe × type de chambre, par nuit, séjours partiels** | 🔴 Difficile | Le cœur du système. Beaucoup de cas particuliers (p. ex. deux personnes qui réservent le dernier lit en même temps), tests approfondis nécessaires |
| Écrans de gestion pour le coordinateur (aperçu par nuit, approuver, déplacer, ajuster la capacité) | 🟡–🔴 Moyen à difficile | Beaucoup d'écrans, et ils doivent être assez simples pour des bénévoles |
| Paiement avec Mollie | 🟡 Moyen | Le *webhook* (Mollie signale au site quand le paiement a été effectué), paiements échoués ou remboursés, virements |
| Détecter les nouveaux + e-mail séparé | 🟢 Facile | Question dans le formulaire et/ou recherche de l'adresse e-mail dans les inscriptions précédentes |
| E-mails de rappel automatiques | 🟡 Moyen | Planification avec une vraie *tâche cron*, et un plugin SMTP pour que les e-mails n'arrivent pas dans les spams (voir la question 31 dans [06 – Questions ouvertes](06-open-questions.md)) |
| Multilinguisme (FR/NL/EN) du formulaire et des e-mails | 🟡 Moyen | Rendre tous les textes traduisibles, fonctionner avec Polylang |
| RGPD / vie privée | 🟡 Moyen | Sécuriser les données personnelles, les exporter et les effacer sur demande, durée de conservation |
| Entretien à long terme | 🟡 Continu | À chaque nouvelle version de WordPress ou de PHP, vérifier si le plugin fonctionne encore |

Estimation grossière pour le système **complet** : pour un développeur WordPress expérimenté, plutôt des semaines à quelques mois que des jours. Avec l'aide de l'IA, c'est faisable, mais quelqu'un doit comprendre, tester et entretenir le système. Il s'agit de données personnelles et de paiements, donc les erreurs ne sont pas anodines.

### 6.2 Trois approches
| Approche | Que construisons-nous nous-mêmes ? | Évaluation |
|---|---|---|
| **A. Tout dans un plugin propre** | Tout ce qui figure dans le tableau en 6.1 | Le plus de liberté, mais le plus de travail, et fortement dépendant d'un seul développeur |
| **B. Plugin existant + petite extension propre** | Uniquement ce qui n'existe nulle part : surtout la **logique d'occupation** (capacité par catégorie et par nuit) et l'**aperçu pour le coordinateur**. Le formulaire, le paiement (Mollie) et les e-mails viennent d'un plugin de formulaires ou de réservation existant. | **Préférence provisoire** |
| **C. Uniquement un plugin existant** | Rien ; les choix de conception de [09](09-registration-and-occupancy.md) deviennent plus simples (p. ex. capacité par catégorie pour toute la retraite au lieu de par nuit) | Le moins de travail ; n'atteint probablement pas tout ce que nous voulons |

### 6.3 Pourquoi l'option B ?
- Nous construisons **uniquement la partie qui n'existe vraiment nulle part**. Les formulaires, les paiements et les e-mails sont des problèmes résolus ; nous les laissons à un plugin entretenu par d'autres.
- Le code propre reste **petit**, donc plus facile à comprendre, à tester et à transmettre.
- Cela correspond à l'approche « nos propres adaptations dans un seul plugin propre, conservé dans Git » (voir 4).
- Si l'extension propre devient quand même trop grande plus tard, c'est un signal pour envisager la solution hybride (voir 5).

### 6.4 Encore à étudier et à discuter
- **Quel plugin existant** est la meilleure base ? Notre propre code peut-il bien s'y « accrocher » ? Cela se fait via des *hooks* : des points fixes dans un plugin où du code propre peut intervenir, p. ex. « juste avant qu'une inscription soit enregistrée ». Le plugin offre-t-il assez de hooks, et sont-ils bien documentés ?
- **Où sont stockées les données ?** Le plugin enregistre-t-il les inscriptions sous une forme que notre extension peut lire et compléter (p. ex. l'occupation par nuit), ou avons-nous besoin de notre propre tableau à côté de celui du plugin ?
- **Et si le plugin change ?** Une mise à jour du plugin existant peut casser notre extension. Comment y faire face (tester d'abord sur le site de test) ?
- **Qui entretient l'extension propre** à long terme, et comment s'assurer que plus d'une personne la comprend (documentation, code dans Git) ?
- **Quels choix de conception** de [09](09-registration-and-occupancy.md) (K1–K6) déterminent la taille de l'extension propre ?
- **L'introduire étape par étape ?** P. ex. tester d'abord une version simple (inscription, approbation, e-mails) pour une seule retraite, à côté de l'actuel « Tableau de Pascal », et n'ajouter l'occupation par nuit qu'ensuite.

Méthode de travail : essayer 2–3 plugins candidats sur le site de test en gardant ces questions à l'esprit (voir aussi 7).

## 7. Conclusion et conseil
**Conseil : WordPress**, dans la ligne de D5.
- Tout ce que nous voulons maintenant est possible avec WordPress. La plus grande partie avec des plugins existants ; pour le système d'inscription avec l'occupation (voir [09](09-registration-and-occupancy.md)) probablement avec des **compromis dans les choix de conception** ou un **petit plugin propre** par-dessus un plugin existant (option B, préférence provisoire, voir 6).
- WordPress convient mieux à une organisation de bénévoles : les bénévoles peuvent modifier eux-mêmes, le contenu existant reste, les coûts restent bas et le projet ne dépend pas d'un seul programmeur.
- Laravel n'est clairement meilleur que pour le système d'inscription lui-même. Cela ne justifie pas de reconstruire tout le site.

**Condition :** nous testons cela avant de décider définitivement. Sur le site de test, nous essayons 2–3 plugins de réservation face aux exigences les plus difficiles de [09](09-registration-and-occupancy.md) (capacité par catégorie, séjours partiels, approbation, nouveaux, e-mails de rappel).

**Signaux pour reconsidérer** (envisager alors d'abord la solution hybride, voir 5) :
- aucun des plugins testés n'atteint les exigences minimales, même avec un choix de conception plus simple ;
- le code propre par-dessus le plugin de réservation devient plus grand que le plugin lui-même ;
- les coordinateurs doivent toujours beaucoup transférer manuellement (comme aujourd'hui vers le « Tableau de Pascal »).

## 8. Encore à décider
- D'accord avec le conseil (WordPress, avec la solution hybride comme solution de repli) ? → en cas d'accord, passer D5 de « Proposée » à « Acceptée » dans [05 – Décisions](05-decisions.md).
- Quels 2–3 plugins de réservation testons-nous ? (voir [04 – Technologie et architecture](04-technology-and-architecture.md))
- Quels choix de conception (K1–K6 dans [09](09-registration-and-occupancy.md)) sommes-nous prêts à simplifier si un plugin ne peut pas faire autrement ?
