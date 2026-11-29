# 09 – Inscriptions et taux d'occupation

> Ce document décrit comment le système d'inscription doit gérer les places de couchage. L'objectif est un **taux d'occupation aussi élevé que possible** du centre, avec un système qui donne le moins de travail possible au responsable des inscriptions.
>
> Contexte : voir l'idée « Afficher le nombre de places restantes par catégorie » dans [03 – Idées](03-ideas.md), les exigences R8 et R10 dans [02 – Objectifs et exigences](02-goals-and-requirements.md), et « Exigences clés pour les inscriptions » dans [04 – Technologie et architecture](04-technology-and-architecture.md).
>
> Les champs marqués *(à compléter)* doivent encore être complétés avec des données concrètes.

## 1. Pourquoi c'est complexe
L'automatisation des inscriptions est difficile à cause d'une combinaison de facteurs :
- **Les dortoirs n'ont pas tous la même taille.** Un dortoir n'est donc pas une « unité » fixe de places.
- **Les hommes et les femmes dorment séparément.** La capacité doit être calculée par genre, tant dans les dortoirs que pour les chambres individuelles.
- **Tout le monde ne vient pas pour toute la retraite.** Certaines personnes s'inscrivent pour une partie (p. ex. 5 des 10 jours). Un lit peut alors être occupé pendant une moitié de la retraite et libre pendant l'autre.
- **L'objectif est un taux d'occupation maximal.** Un système simple (p. ex. « encore X places libres ») peut gaspiller des places. Exemple : deux personnes qui viennent chacune pour la moitié de la retraite peuvent partager un même lit, mais seulement si le système calcule par nuit.

C'est pourquoi des **choix de conception** sont nécessaires (voir 4), et le responsable doit pouvoir **intervenir manuellement** (voir 5).

## 2. Données sur l'hébergement
### 2.1 Dortoirs
| Dortoir | Nombre de lits | Pour hommes / femmes / variable | Remarques |
|---|---|---|---|
| *(à compléter)* | | | |

### 2.2 Chambres individuelles
| | Nombre de chambres | Remarques |
|---|---|---|
| Hommes | *(à compléter)* | |
| Femmes | *(à compléter)* | |
| Variable (peut être choisi par retraite) | *(à compléter)* | |

### 2.3 Places non disponibles pour les participants
P. ex. pour l'enseignant, les bénévoles (veyyavacca), la cuisine, le traducteur. *(à compléter)*

## 3. Règles pour le système d'inscription
Règles que nous voulons imposer au système. Exemples de règles possibles (pas encore décidées) :
- Nombre minimal de nuits à réserver : *(à compléter)*
- Jours d'arrivée et de départ autorisés (n'importe quel jour, ou seulement certains jours) : *(à compléter)*
- Priorité pour ceux qui viennent pour toute la retraite (p. ex. inscriptions partielles définitives seulement à partir d'une certaine date) : *(à compléter)*
- Chambres individuelles seulement pour certains participants ou certaines durées : *(à compléter)*
- Combien de temps une place est retenue provisoirement en attendant l'approbation ou le paiement : *(à compléter)*

## 4. Choix de conception
| # | Choix | Options possibles |
|---|---|---|
| K1 | **Comment le système calcule-t-il la capacité ?** | a) par catégorie (genre × type de chambre), pour toute la retraite · b) par nuit et par catégorie · c) par lit et par nuit |
| K2 | **Quelle flexibilité pour la durée du séjour ?** | a) uniquement toute la retraite · b) blocs fixes (p. ex. première moitié / seconde moitié / weekend) · c) jour d'arrivée et de départ libre |
| K3 | **Quand les lits sont-ils attribués ?** | a) automatiquement lors de l'inscription · b) le système compte seulement les places, le responsable répartit les lits ensuite |
| K4 | **Les dortoirs sont-ils fixes par genre ?** | a) fixes · b) à choisir par retraite, en fonction des inscriptions |
| K5 | **Que se passe-t-il si une catégorie est complète ?** | a) liste d'attente · b) proposer un autre type de chambre (p. ex. dortoir au lieu de chambre individuelle) · c) les deux |
| K6 | **Quel lien entre l'occupation et l'approbation (R10) ?** | a) place réservée provisoirement lors de l'inscription · b) place réservée seulement après approbation ou paiement |

Ces choix sont liés au choix du plugin d'inscription (voir [04 – Technologie et architecture](04-technology-and-architecture.md)) : tous les plugins ne peuvent pas calculer par nuit ou par lit. Les décisions vont dans [05 – Décisions](05-decisions.md).

## 5. Intervention manuelle
Même quand le système fonctionne, le responsable doit pouvoir intervenir au fur et à mesure que les inscriptions arrivent, par exemple :
- voir un aperçu de l'occupation **par nuit**, par dortoir et par genre ;
- déplacer des participants vers un autre lit, un autre dortoir ou un autre type de chambre ;
- adapter temporairement la capacité (p. ex. un matelas supplémentaire, ou bloquer un lit) ;
- attribuer un dortoir aux hommes ou aux femmes pour une retraite ;
- confirmer manuellement quelqu'un de la liste d'attente ;
- ignorer exceptionnellement une règle du point 3 pour un participant.

## 6. Procédure actuelle (aujourd'hui)
> **Version provisoire.** Notée rapidement par LH ; sera clarifiée et complétée plus tard.

Voici comment le responsable des inscriptions traite une inscription aujourd'hui :

**A. Réception d'une nouvelle inscription (Google Forms)**
1. Un **e-mail** arrive de Google Forms : un nouveau formulaire a été rempli.
2. Ouvrir le formulaire dans Google Forms, aller dans l'onglet **Réponses** et cliquer sur **Ouvrir dans Sheets**.
3. Dans le Google Sheet associé, chaque inscription se trouve sur sa propre **ligne**.
4. **Copier toutes les lignes** du sheet.

**B. Transfert vers le « Tableau de Pascal »**

5. Ouvrir le **« Tableau de Pascal »** (tableur créé dans OpenOffice / LibreOffice Calc) et **activer les macros**.
6. Ouvrir l'onglet **Formulaire des méditants**.
7. **Tout effacer** sous le repère **Effacer**.
8. **Coller** toutes les lignes copiées du Google Sheet.
9. Cliquer sur le bouton **Transfer** :
   - à côté de **Bénévoles** → pour les bénévoles ;
   - à côté de **Méditants** → pour les méditants.

**C. Finalisation**

10. Dans l'onglet **Participants**, choisir manuellement le **type de chambre (CH)** pour chaque participant.
11. Ouvrir l'onglet **Caisse**. *(suite à compléter)*

**Encore à clarifier**
- Copie-t-on chaque fois **toutes** les lignes (y compris celles déjà traitées), ou seulement les nouvelles ?
- Que se passe-t-il exactement avec « Transfer » ? Les inscriptions en double sont-elles détectées ?
- Que signifie exactement « CH » (chambre = type de chambre ?) et quelles valeurs sont possibles ?
- Que se passe-t-il dans l'onglet **Caisse**, et quelles étapes suivent ensuite (confirmation au participant, paiement, répartition des lits) ?
- Y a-t-il un Google Form (et un sheet) par retraite, ou un seul pour tout ?

## 7. Questions ouvertes
1. Comment les lits sont-ils répartis aujourd'hui dans le « Tableau de Pascal » ? Qu'est-ce qui fonctionne bien et qu'est-ce qui ne fonctionne pas ?
2. À quelle fréquence y a-t-il des inscriptions partielles, et pour quelle durée en général ?
3. Arrive-t-il qu'un dortoir passe des hommes aux femmes (ou inversement) en fonction des inscriptions ?
4. Combien de lits faut-il en moyenne pour l'enseignant et les bénévoles ?

## 8. Sources
- Idée de Laurent (A-14d) et commentaire de LH dans [03 – Idées](03-ideas.md).
- Le « Tableau de Pascal » (encore à consulter, voir [06 – Questions ouvertes](06-open-questions.md), question 9).
