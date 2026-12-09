# 01 – Situation actuelle

> Analyse de https://dhammagroupbrussels.be/ au 2026-11-20. Ajoutez vos constatations ci-dessous, avec la source et la date.

## Technologie
- **CMS :** WordPress, version **6.8.13** (tableau de bord, 2026-11-22).
- **Maintenance :** **11 mises à jour** sont en attente dans le tableau de bord (2026-11-22). Le site n'est donc probablement pas mis à jour régulièrement. Quelles mises à jour : encore à examiner.
- **Thème :** le thème « Rara » (mentionné dans le pied de page). Look daté, mauvaise expérience sur mobile.
- **Langues :** français, néerlandais, anglais, allemand (sélecteur de langue). Géré par la version gratuite de **Polylang** (confirmé dans le tableau de bord, 2026-11-28 ; voir « Plugins installés » ci-dessous). Le site néerlandais a une autre structure de menu et d'autres URL que le site français.
- **Jetpack :** confirmé dans le tableau de bord (2026-11-22). Fournit notamment le CDN pour les images et les statistiques de visite (« Stats »). Ces statistiques peuvent montrer quelles pages sont les plus visitées.
- **Types de contenu propres :** le tableau de bord contient les éléments de menu **Bibliotheque** et **Audiotheque** (2026-11-22). Ce sont probablement des *custom post types* (types de contenu personnalisés, ajoutés par un plugin ou par le thème). Encore à découvrir : quel plugin les crée et combien d'éléments ils contiennent. Ce contenu devra plus tard être migré vers le nouveau site.
- **Plugin de cookies :** Cookie Compliance (Hu-manity.co, anciennement « Cookie Notice »). La bannière néerlandaise affiche un espace réservé cassé `[cookies_policy_link]`.
- **Les commentaires** sont activés sur la page d'accueil (probablement inutile).
- **Hébergement :** formule d'hébergement propre chez **Hetzner** (hébergeur allemand), pas WordPress.com. Source : *Outils → Santé du site → Infos* dans le tableau de bord. Le chemin du dossier WordPress (`/usr/www/users/…`) est typique de l'hébergement web Hetzner, et un outil de détection d'hébergeur en ligne a confirmé Hetzner (2026-11-29).
  - **Serveur :** Linux (x86_64), serveur web **Apache** (2026-11-29).
  - **Panneau de gestion de l'hébergement :** **konsoleH** (`konsoleh.hetzner.com`). Lowie a les identifiants (2026-11-29). Encore à examiner : formule, durée et prix, sous-domaines, bases de données, sauvegardes de Hetzner, version de PHP, espace disque.
  - **Nom de domaine :** encore à vérifier s'il est aussi enregistré chez Hetzner (à rechercher via whois.dnsbelgium.be).
  - Voir aussi la question ouverte 5 dans [06 – Questions ouvertes](06-open-questions.md).

### Plugins installés
Source : liste des plugins dans le tableau de bord, 2026-11-28. Au total **18 plugins** : 15 actifs, 3 inactifs. Il y a aussi 1 *drop-in* (un fichier PHP spécial dans le dossier `wp-content`, généralement pour la mise en cache ; non visible dans la liste). 16 plugins ont les mises à jour automatiques activées, 2 non.

| Plugin | Version | Statut | À quoi sert-il | Remarque |
|---|---|---|---|---|
| Advanced Editor Tools | 5.10.1 | actif | Boutons supplémentaires dans l'éditeur (Gutenberg et classique) | |
| Akismet Anti-spam | 5.7.2 | **inactif** | Filtre anti-spam pour les commentaires et les formulaires | Non configuré (pas de clé API) |
| BBQ Firewall | 20261106 | actif | Pare-feu simple contre les requêtes malveillantes | |
| Classic Editor | 1.7.0 | actif | Rétablit l'ancien éditeur WordPress | Indique une ancienne façon de travailler |
| Contact Form 7 | 6.1.7 | actif | Formulaires de contact | |
| Cookie Compliance (Hu-manity.co) | 3.1.21 | actif | Bannière de cookies et consentement (RGPD) | Voir l'espace réservé cassé ci-dessus |
| Easy Updates Manager | 9.0.24 | **inactif** | Gérer les mises à jour | |
| Ivory Search | 5.5.20 | actif | Fonction de recherche avancée | |
| Jetpack | 15.8.1 | actif | Statistiques, CDN pour les images, sécurité | |
| Polylang | 3.9.2 | actif | Multilinguisme (FR/NL/EN/DE) | Version gratuite |
| PublishPress Authors Free | 4.18.0 | actif | Plusieurs auteurs par article | La mise à jour vers 4.20.1 était bloquée (PHP trop ancien) ; **mis à jour après la mise à jour de PHP** (2026-12-09) |
| PublishPress Capabilities Free | 2.53.0 | actif | Gérer les rôles et les droits des utilisateurs | La mise à jour vers 2.54.0 était bloquée (PHP trop ancien) ; **mis à jour après la mise à jour de PHP** (2026-12-09) |
| PublishPress Permissions Free | 4.9.1 | actif | Restreindre l'accès aux pages/articles par rôle | La mise à jour vers 5.0.3 était bloquée (PHP trop ancien) ; **mis à jour après la mise à jour de PHP** (2026-12-09) |
| Query Monitor | 3.18.0 | actif | Outil de développeur (erreurs, requêtes lentes) | Mise à jour vers 4.1.2 disponible ; mises à jour automatiques désactivées. Ne devrait normalement pas être actif sur un site en production |
| Ray Enterprise Translation | 1.7.5 | actif | Traduction automatique via le cloud | Probablement lié à Polylang. Encore à vérifier : payant ? |
| Recent Posts Widget With Thumbnails | 7.2.0 | actif | Liste des articles récents dans la barre latérale | |
| UpdraftPlus – Backup/Restore | 1.26.16 | actif | Sauvegardes | Fichiers et base de données : **une fois par mois** (2026-11-28). Exclusions par défaut (cache, dossiers temporaires, anciennes sauvegardes). **Pas de stockage externe** : les sauvegardes se trouvent uniquement sur le serveur web lui-même (2026-11-28). |
| Yoast SEO | 25.4 | **inactif** | Optimisation pour les moteurs de recherche | Mises à jour automatiques désactivées |

**Ce qui frappe :**
- La **version de PHP** du serveur est trop ancienne pour les dernières versions des trois plugins PublishPress. PHP est le langage de programmation dans lequel WordPress tourne ; une ancienne version est un risque de sécurité et doit être mise à niveau chez l'hébergeur. **C'est urgent.**

> **Important – mise à jour de PHP :** la mise à jour de PHP est **très urgente** (sécurité). Des sauvegardes sont déjà faites, mais **juste avant la mise à jour de PHP, faites d'abord une nouvelle sauvegarde** (fichiers et base de données) dans UpdraftPlus, et téléchargez-la sur votre propre ordinateur (les sauvegardes se trouvent actuellement uniquement sur le serveur web). Ainsi, nous pourrons revenir en arrière si un plugin ou le thème ne fonctionne pas avec la nouvelle version de PHP. *(2026-11-29)*
>
> **À faire :** contacter Matthias pour lui demander s'il est d'accord de mettre PHP à jour. *(2026-11-29)* → **Accord obtenu** *(2026-12-08)* ; la sauvegarde récente a été faite (voir le point sur les sauvegardes ci-dessous).
>
> **Réalisé** *(8–9 décembre 2026)* : PHP passé de **7.4.33 à 8.3** dans konsoleH (HOSTING CONFIGURATION → PHP), après accord des personnes concernées par e-mail. Vérifié au préalable : le `.htaccess` dans `public_html` ne fixe pas sa propre version de PHP. Testé : 38 pages publiques importantes et 150 pages prises au hasard dans le sitemap (aucune erreur), et dans le panneau d'administration le tableau de bord, l'éditeur, Bibliotheque, Audiotheque, Languages, Plugins et UpdraftPlus. Site Health n'affiche plus de problème critique. Ensuite, les mises à jour de plugins bloquées ont été faites (entre autres les trois plugins PublishPress) : réussi.
>
> **Encore à faire, chaque fois séparément :** mettre WordPress à jour de 6.8.13 vers 7.2 (avec d'abord une nouvelle sauvegarde) ; augmenter `max_execution_time` (actuellement 60 secondes) ; résoudre structurellement le problème des sauvegardes (voir ci-dessous) ; interroger Hetzner sur la lenteur du serveur.
- **Bibliotheque** et **Audiotheque** ne proviennent d'aucun plugin de cette liste. Il n'y a pas non plus de *must-use plugins* (plugins qui n'apparaissent pas dans la liste normale ; confirmé dans les réglages d'UpdraftPlus, 2026-11-28). Ils sont donc presque certainement créés par le thème (Rara) ou par du code propre (p. ex. dans `functions.php`). Encore à découvrir.
- Les **sauvegardes** (UpdraftPlus) ne sont faites qu'**une fois par mois**, pour les fichiers comme pour la base de données. En cas de problème, jusqu'à un mois de modifications peut être perdu. De plus, **aucun stockage externe** n'est configuré : les sauvegardes se trouvent uniquement sur le serveur web. Si le serveur tombe en panne ou si le site est piraté, le site et les sauvegardes sont perdus.
  - **Les sauvegardes planifiées échouaient depuis un an et demi** *(constaté le 2026-12-08)*. Presque toutes les sauvegardes ont démarré vers 00h50 la nuit : ce sont les sauvegardes mensuelles planifiées, et pendant un an et demi elles se sont à chaque fois arrêtées à mi-chemin, à cause de la lenteur du serveur. Chaque tentative ratée a laissé des morceaux derrière elle. C'est ainsi qu'environ 3 GB de fichiers de sauvegarde inutilisables se sont accumulés sur le serveur. Cela signifie aussi que pendant tout ce temps, le site n'avait **pas de sauvegarde automatique fiable**, seulement de temps en temps une qui réussissait par hasard. Il faudra **résoudre cela de manière structurelle** plus tard.
    - Source : après « Rescan local folder for new backup sets » dans UpdraftPlus, 10 sauvegardes incomplètes sont apparues (juin 2025 – décembre 2026), chacune avec seulement une partie des éléments et sans base de données. UpdraftPlus utilisait 4 GB au total, dont seulement environ 1 GB pour les deux sauvegardes valables.
    - Le **serveur est exceptionnellement lent** : lors d'une sauvegarde manuelle le 7 décembre, la compression des plugins (60 MB) a pris presque 5 heures, et l'ensemble de la sauvegarde a tourné environ 9,5 heures avant de se bloquer avant la base de données. La base de données a dû être sauvegardée séparément (8 décembre). Cause possible : puissance de calcul ou vitesse de disque limitée du forfait d'hébergement (« Level 1 »), encore à vérifier auprès de Hetzner.
    - Autres constats lors de ce contrôle : l'espace disque du forfait d'hébergement était presque plein (8 sur 10 GB) ; UpdraftPlus ne conserve qu'**1** sauvegarde (les plus anciennes sont supprimées automatiquement) ; **aucune sauvegarde automatique de la base de données** n'était plus planifiée ; le log confirme **PHP 7.4.33**. Les anciens dossiers `-old` d'une sauvegarde restaurée autrefois ont été supprimés le 2026-12-08.
    - **Nettoyage effectué (2026-12-08) :** d'abord une nouvelle sauvegarde complète a été faite et téléchargée sur notre propre ordinateur (fichiers 7 décembre, base de données 8 décembre ; ensemble ± 1 GB), tout comme la sauvegarde précédente (19 novembre / 8 octobre). Ensuite, les dossiers `-old` et les 10 sauvegardes incomplètes ont été supprimés. UpdraftPlus n'utilise plus que ± 1 GB (contre 4 GB) ; l'espace disque du forfait d'hébergement est passé de **8 à 4 GB** (sur 10 GB, selon konsoleH).
- Les trois plugins PublishPress indiquent que différents rôles d'utilisateurs et du contenu protégé ont été configurés à un moment donné. Encore à vérifier quelles pages sont protégées (utile pour les informations internes destinées aux bénévoles).
- Il n'y a **aucun plugin SEO actif** (Yoast est désactivé).

## Structure du site (menu français)
- Actualités
- À propos : historique, centre Dhammaramsi, enseignants, accompagnateurs laïcs, Vipassana, retraites Mahasi/Abhidhamma/Metta, photos
- Agenda
- Retraites : retraites intensives, weekends intensifs, journées intensives, stages pour jeunes, séjours individuels, séjours méditatifs
- Activités : soirées hebdomadaires, soirées en ligne, journées veyyavacca, journée des enfants
- Ressources : bibliothèque, publications, enseignements audio
- Contact
- Pied de page : dons / bénévolat, politique de confidentialité

Le menu est grand et profond. La navigation complète apparaît deux fois dans le code de la page.

## Lieux
- **Bruxelles – Montgomery** (rue de la Duchesse 2)
- **Centre Dhammaramsi – Rivière** (Route de Floreffe 22), le principal centre de retraite
- **Boitsfort** (avenue Franklin Roosevelt 264)

## Page agenda
- Une seule longue page de texte tapée à la main (~16 000 caractères), avec des titres par mois et une ligne par événement. Pas de plugin d'agenda.
- Entrée typique : `JJ/MM – JJ/MM : [événement] guidé par [enseignant] … – INSCRIPTION`.
- Le lieu et le prix **manquent** généralement dans l'agenda.
- Certaines entrées sont marquées « à confirmer ».
- Des liens renvoient à des pages d'anciennes années (p. ex. `abhidhammaretraite2020`, `herfstretraite-2025`).
- Un texte isolé « 2.12.0.0 » apparaît en haut.
- Pas d'ancres ni de navigation par mois. Difficile à lire sur smartphone.

## Inscription et paiement
- Presque chaque événement renvoie à un **Google Form** séparé. Certains liens manquent.
- **Pas de paiement en ligne.** Paiement par virement.
- Les prix sont répartis sur différentes pages de retraites, par exemple :
  - retraites intensives : 27 €/jour (dortoir), 40 €/jour (chambre individuelle) ;
  - weekend : 50 € (dortoir), 80 € (chambre individuelle) ;
  - journée de retraite : minimum 20 € ;
  - l'enseignement est gratuit ; un don (dāna) à l'enseignant est d'usage.
- Dons : ordre permanent vers le compte de Dhamma Group asbl (sur la page des dons).

## Pages de retraite
- Les pages de retraite (p. ex. https://dhammagroupbrussels.be/en/abhidhammaretreat/) contiennent des informations qui ne sont en réalité destinées ou utiles qu'aux collaborateurs internes du centre (bénévoles), et non aux visiteurs qui veulent participer à la retraite.
- Ces informations internes sont mélangées aux informations pour les participants. La page devient ainsi plus longue et plus confuse pour les visiteurs.
- **Souhaité :** séparer les informations. Les informations internes doivent être visibles uniquement pour les bénévoles, dans un encadré clairement séparé.

## Problèmes principaux (résumé)
1. Look dépassé, pas adapté aux mobiles.
2. Trop complexe : grand menu, trop d'étapes avant le bouton d'inscription.
3. L'agenda est un texte illisible sans structure (pas de lieu, de prix ni de filtres).
4. Inscriptions dispersées sur des Google Forms ; pas de paiement en ligne ; pas d'aperçu des places disponibles.
5. Traduire le contenu en 3–4 langues demande beaucoup de travail manuel.
6. Petits bugs : texte de cookies cassé, texte isolé, liens obsolètes.
7. Faible référencement sur Google (8e pour « vipassana » en Flandre – voir [03 – Idées](03-ideas.md)).
8. Les pages de retraite mélangent les informations internes pour les bénévoles et les informations pour les participants.
