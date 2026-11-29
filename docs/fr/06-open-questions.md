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
26. **Ray Enterprise Translation** (traduction automatique) est-il payant, et est-il encore utilisé ?
27. Pourquoi **Query Monitor** (outil de développeur) est-il activé, et peut-il être désactivé ? Pourquoi **Yoast SEO** est-il désactivé ?
28. Qu'est-ce que le **drop-in** mentionné dans la liste des plugins (généralement un fichier de mise en cache) ?
