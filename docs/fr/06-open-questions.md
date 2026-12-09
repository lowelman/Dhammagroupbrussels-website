# 06 – Questions ouvertes

> Questions pour le conseil d'administration, les organisateurs et les bénévoles. Ajoutez la réponse (avec nom et date) sous la question, et reportez les réponses importantes dans [05 – Décisions](05-decisions.md).

## Organisation
1. Qui décide pour le site web (conseil d'administration, groupe communication, …) ? Qui donne l'approbation finale ?
2. Quel est le budget (hébergement, plugins payants, frais de paiement, éventuellement un designer) ?
3. Y a-t-il une échéance (p. ex. avant la saison des retraites 2027) ?
4. Qui gérera le contenu par la suite (agenda, pages, traductions) ?

## Site actuel
5. Où le site est-il hébergé, et qui a les identifiants (hébergement, nom de domaine, administration WordPress) ? S'agit-il de WordPress.com ou d'un hébergement propre (quel hébergeur et quel abonnement) ? Propose-t-il une **fonction de staging**, ou pouvons-nous créer un **sous-domaine** avec une deuxième installation WordPress ? (nécessaire pour construire le nouveau site pendant que le site actuel reste en ligne, voir [04 – Technologie et architecture](04-technology-and-architecture.md))
   *(Réponse partielle, 2026-11-29 : formule d'hébergement propre chez **Hetzner**, gérée via konsoleH ; Lowie a les identifiants. Voir [01 – Situation actuelle](01-current-situation.md). Encore à vérifier : quelle formule et quelle durée/quel prix, si un sous-domaine avec une deuxième installation WordPress est possible (l'hébergement web Hetzner n'a probablement pas de fonction de staging en un clic), où le nom de domaine est enregistré, et qui d'autre a des identifiants.)*
6. Quel plugin multilingue est utilisé (WPML ou Polylang) ? Est-ce une licence payante ? *(Répondu, 2026-11-28 : Polylang, version gratuite, voir la liste des plugins dans [01 – Situation actuelle](01-current-situation.md). Encore à vérifier : si le plugin « Ray Enterprise Translation » (traduction automatique) est payant.)*
7. Y a-t-il des statistiques (Google Analytics, statistiques Jetpack) sur les visites ? *(Réponse partielle, 2026-11-22 : Jetpack Stats est actif dans le tableau de bord. Encore à vérifier : s'il y a aussi Google Analytics, et quelles pages sont les plus visitées.)*
8. Le site doit-il rester en 4 langues (FR, NL, EN, DE), ou l'allemand n'est-il plus nécessaire ?

## Inscription et paiement
9. Qu'est-ce que le **« Tableau de Pascal »** exactement ? Pouvons-nous le consulter ? Qui l'utilise et comment ?
10. Comment se déroule une inscription aujourd'hui, étape par étape (Google Form → coordinateur → confirmation → paiement) ?
11. Quelles inscriptions doivent être approuvées manuellement ? Toutes, ou seulement celles des nouveaux ?
12. Quels moyens de paiement voulons-nous (Bancontact, Payconiq, carte, virement) ? Le compte bancaire de l'asbl permet-il un prestataire de paiement comme Mollie ?
13. Comment gérons-nous le dāna / les contributions libres et les prix réduits ?
14. Quelle est la politique d'annulation et de remboursement ?

## Agenda et communication
15. Le Google Calendar de Thu Huong : que contiendra-t-il, et peut-il être relié à l'agenda du site (ou le site doit-il devenir la source) ?
    - Proposition : le site devient la source, voir D8 dans [05 – Décisions](05-decisions.md). Encore à vérifier avec Thu Huong : que contient son Google Calendar aujourd'hui, et est-il encore nécessaire à côté du flux du site ?
16. Pouvons-nous voir les envois Mailchimp existants ?
17. Y a-t-il une page ou un groupe Facebook, ou d'autres comptes sur les réseaux sociaux ? Qui les gère ?
18. Quelles informations internes par événement doivent être visibles uniquement pour les bénévoles ?

## Contenu
19. Y a-t-il de bonnes photos du centre et de ses environs (et l'autorisation de les utiliser) ?
20. Qui pourrait réaliser une vidéo explicative, ou une interview d'un bénévole ?

## Méthode de travail
21. Comment les membres techniques de l'équipe recueillent-ils les contributions (idées, remarques, corrections) des personnes non techniques, pour qu'elles arrivent chez le responsable des documents sous forme de GitHub Issue ? (voir D7 dans [05 – Décisions](05-decisions.md))

## Site actuel – d'après la liste des plugins (2026-11-28)
Voir la liste des plugins dans [01 – Situation actuelle](01-current-situation.md).

22. Quelle **version de PHP** tourne actuellement sur le serveur, et l'hébergeur peut-il la mettre à niveau ? Qui peut le demander ? **Très urgent.**
    - **À faire :** contacter Matthias pour lui demander s'il est d'accord de mettre PHP à jour. *(2026-11-29)*
    - **Important :** juste avant la mise à jour, faire une nouvelle sauvegarde (fichiers et base de données) et la télécharger.
23. D'où viennent les types de contenu **Bibliotheque** et **Audiotheque** (thème, code propre dans `functions.php`, ou un *must-use plugin*) ? Combien d'éléments contiennent-ils ? *(Réponse partielle, 2026-11-28 : il n'y a pas de must-use plugins, donc le thème ou du code propre. Encore à vérifier lequel des deux, et combien d'éléments.)*
24. À quoi servent les trois plugins **PublishPress** ? Quels rôles d'utilisateurs existent, et quelles pages sont protégées ?
25. **UpdraftPlus** fait-il vraiment des sauvegardes régulières ? À quelle fréquence, et où sont-elles conservées (uniquement sur le serveur, ou aussi à l'extérieur) ? *(Répondu, 2026-11-28 : fichiers et base de données une fois par mois, uniquement sur le serveur web ; aucun stockage externe n'est configuré. Encore à décider : quel stockage externe nous relions (p. ex. Google Drive ou Dropbox de l'asbl), qui a accès à ce compte, et à quelle fréquence une sauvegarde est faite.)*
    - **Complément 2026-12-08 :** pendant un an et demi, les sauvegardes planifiées se sont à chaque fois arrêtées à mi-chemin à cause de la lenteur du serveur ; il n'y avait donc pas de sauvegarde automatique fiable. Voir « Ce qui frappe » dans [01 – Situation actuelle](01-current-situation.md). À résoudre de manière structurelle : pourquoi le serveur est-il si lent (forfait « Level 1 » ?), et comment obtenir des sauvegardes qui réussissent et sont conservées en dehors du serveur ?
26. **Ray Enterprise Translation** (traduction automatique) est-il payant, et est-il encore utilisé ?
27. Pourquoi **Query Monitor** (outil de développeur) est-il activé, et peut-il être désactivé ? Pourquoi **Yoast SEO** est-il désactivé ?
28. Qu'est-ce que le **drop-in** mentionné dans la liste des plugins (généralement un fichier de mise en cache) ?

## Nouveau site – code et sauvegardes
29. Quelles parties du nouveau site mettons-nous dans **Git/GitHub**, et comment organisons-nous les **sauvegardes** ? *(2026-12-02)*
    - Approche habituelle : uniquement le **code** dans Git (thème propre ou thème enfant, plugins ou extraits de code propres, la liste des plugins utilisés et de leurs versions, les fichiers Docker pour le développement local). WordPress lui-même et les plugins de tiers sont réinstallés et ne sont pas conservés dans Git.
    - **Jamais** dans Git, même pas dans un dépôt privé : la **base de données** (contient des données personnelles des participants), les **uploads** (photos, PDF) et `wp-config.php` (mots de passe et clés secrètes). La base de données et les uploads sont protégés par des **sauvegardes** (voir la question 25).
    - Encore à décider : (a) l'approche simple (uniquement le thème et le code propre dans Git) ou une configuration plus avancée (p. ex. Bedrock avec Composer et déploiement automatique via GitHub Actions) ; (b) le même dépôt que les documents du projet ou un dépôt séparé ; (c) à quelle fréquence et où les sauvegardes sont conservées, et qui y a accès.

## Nouveau site – système d'inscription et e-mails
30. Pouvons-nous intégrer un **système d'inscription automatique** (une « app ») dans WordPress ? *(LH, 2026-12-04)*
    *(Partiellement répondu, 2026-12-04 : **oui**, de trois manières. Voir aussi [04 – Technologie et architecture](04-technology-and-architecture.md).)*
    - **a) Un plugin WordPress** (recommandé) : le système d'inscription tourne dans le site lui-même et les données sont stockées dans notre propre base de données. Exemples : *Events Manager Pro*, *WooCommerce* + une extension de réservation, ou un plugin de formulaires comme *Fluent Forms* ou *Gravity Forms*. Le paiement via Mollie est possible avec la plupart de ces plugins.
    - **b) Une plateforme de réservation externe** affichée dans le site (p. ex. avec un widget ou une *iframe*, une fenêtre d'un autre site à l'intérieur d'une page). Rapide à mettre en place, mais cela coûte par inscription, les données sont stockées par une autre entreprise, et le processus d'approbation est difficile à adapter.
    - **c) Un plugin propre sur mesure** : correspond exactement aux besoins, mais l'entretien dépend alors d'un seul développeur.
    - **Reste à voir :** aucun plugin standard ne pourra probablement faire tout ce dont nous avons besoin (capacité par sexe et type de chambre, inscription pour une partie d'une retraite, approbation manuelle, détection des nouveaux, e-mails automatiques ; voir [09 – Inscriptions et taux d'occupation](09-registration-and-occupancy.md)). C'est pourquoi nous testerons 2–3 plugins sur le site de test. Ce qui manque pourrait éventuellement être ajouté avec une petite extension propre par-dessus le plugin choisi.
31. Comment faire en sorte que les **e-mails automatiques du site** arrivent bien et ne finissent pas dans les spams ? *(LH, 2026-12-04)*
    - Par défaut, WordPress envoie les e-mails via le serveur web. Ils arrivent souvent dans les spams. Solution : un *plugin SMTP* (p. ex. *WP Mail SMTP* ou *FluentSMTP*) qui envoie les e-mails via un vrai service de messagerie (p. ex. la boîte mail de l'asbl, ou un service comme Brevo ou Mailgun).
    - Pour cela, le domaine `dhammagroupbrussels.be` doit recevoir les bons réglages DNS (*SPF*, *DKIM* et *DMARC* : des enregistrements techniques qui prouvent que les e-mails viennent vraiment de notre domaine). À vérifier : où le domaine est géré et qui peut le configurer (voir aussi la question 5).
    - Encore à décider : depuis quelle adresse et via quel service les e-mails sont envoyés, et ce que cela coûte.
32. L'**option B** (un plugin existant + une petite extension propre) est-elle vraiment la bonne approche pour le système d'inscription ? *(LH, 2026-12-04)*
    - Préférence provisoire, voir D9 dans [05 – Décisions](05-decisions.md). À étudier davantage et à discuter avec l'équipe.
    - Les questions qui doivent encore trouver une réponse (quel plugin de base, où sont stockées les données, que se passe-t-il lors des mises à jour du plugin, qui entretient l'extension, introduction étape par étape) : voir le chapitre 6.4 dans [10 – WordPress ou Laravel ?](10-wordpress-vs-laravel.md).
