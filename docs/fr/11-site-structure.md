# 11 – Structure du nouveau site

> Statut : **proposition à discuter** (LH, 2026-12-09). Pas encore de décision. Les remarques et alternatives sont les bienvenues (voir [07 – Méthode de travail](07-way-of-working.md)).

## 1. Pourquoi une nouvelle structure ?
Le menu actuel est grand et profond (voir « Structure du site » dans [01 – Situation actuelle](01-current-situation.md)) :
- 7 éléments principaux, avec sous « À propos » et « Retraites » chaque fois 6 à 9 sous-éléments ;
- une page séparée par type de retraite (Mahasi, Abhidhamma, Sutta, Metta, …) ;
- des activités réparties entre « Retraites », « Activités » et un agenda tapé à la main.

Les visiteurs ont donc du mal à trouver la page qu'ils cherchent. Cela va à l'encontre de l'exigence **R2** (seulement quelques clics jusqu'au bouton d'inscription) et **R18** (facile à entretenir) dans [02 – Objectifs et exigences](02-goals-and-requirements.md).

## 2. Principes
1. **Organisé selon ce que le visiteur veut faire**, et non selon l'organisation interne de l'association.
2. **Au maximum 6 éléments principaux** dans le menu et **au maximum 2 niveaux** de profondeur.
3. **Les activités par format** : soirée, journée, week-end, retraite. Ainsi, les visiteurs voient tout de suite que la vipassana n'est pas seulement possible lors d'une longue retraite (idée A-7 dans [03 – Idées](03-ideas.md)). Le **type** de retraite (Mahasi, Abhidhamma, Sutta, Metta, self-retraite) devient une **catégorie ou un filtre**, pas un élément de menu séparé.
4. **Une seule source par activité** : chaque événement est encodé une seule fois dans le plugin d'agenda et apparaît automatiquement dans l'agenda, sur la bonne page de l'offre et sur la page d'accueil (D8 dans [05 – Décisions](05-decisions.md)).
5. **Une entrée claire pour les nouveaux venus** : « Première fois ? » (groupe cible « nouveaux venus » dans 02 ; idées A-9 et A-14e dans 03).
6. **Chaque page a une seule place fixe**, et la structure est **la même dans toutes les langues**.
7. **Les informations internes pour les bénévoles sont derrière un login** (R11), pas dans le menu public.

## 3. La structure en un dessin
```mermaid
flowchart TD
    HOME["Accueil"]
    HOME --> AG["Agenda"]
    HOME --> MED["Méditer avec nous"]
    HOME --> EK["Première fois ?"]
    HOME --> DR["Dhammaramsi"]
    HOME --> BR["Ressources du Dhamma"]
    HOME --> OV["Qui sommes-nous"]

    MED --> M1["Séances hebdomadaires"]
    MED --> M2["Journées de méditation"]
    MED --> M3["Week-ends"]
    MED --> M4["Retraites intensives"]
    MED --> M5["Séjour personnel"]
    MED --> M6["Jeunes et enfants"]

    EK --> E1["Qu'est-ce que la Vipassana ?"]
    EK --> E2["Comment se déroule une retraite ?"]
    EK --> E3["Infos pratiques"]
    EK --> E4["Prix et dāna"]
    EK --> E5["Comment s'inscrire ?"]
    EK --> E6["Questions fréquentes"]

    DR --> D1["Le centre"]
    DR --> D2["Hébergement"]
    DR --> D3["Comment s'y rendre"]
    DR --> D4["Photos"]

    BR --> B1["Enseignements et audio"]
    BR --> B2["Bibliothèque"]
    BR --> B3["Publications"]

    OV --> O1["Tradition et histoire"]
    OV --> O2["Enseignants"]
    OV --> O3["Accompagnateurs laïcs"]
    OV --> O4["Actualités"]
    OV --> O5["Contact"]

    AG -.-> EV["Page par événement avec bouton d'inscription"]
    M1 -.-> EV
    M2 -.-> EV
    M3 -.-> EV
    M4 -.-> EV
```

La même structure en texte :
```
Accueil
├─ Agenda                 (liste + mois, filtres type/langue/lieu, « s'abonner »)
├─ Méditer avec nous      (l'offre, par format)
│   ├─ Séances hebdomadaires (Bruxelles, Boitsfort, Liège ?, en ligne)
│   ├─ Journées de méditation (y compris les journées veyyavacca)
│   ├─ Week-ends          (intensifs, étude et méditation)
│   ├─ Retraites intensives (filtre : Mahasi, Abhidhamma, Sutta, Metta, self-retraite)
│   ├─ Séjour personnel   (séjours individuels et méditatifs)
│   └─ Jeunes et enfants
├─ Première fois ?        (Qu'est-ce que la Vipassana · Comment se déroule une retraite ·
│                          Infos pratiques · Prix et dāna · Comment s'inscrire · Questions fréquentes)
├─ Dhammaramsi            (Le centre · Hébergement · Comment s'y rendre · Photos)
├─ Ressources du Dhamma   (Enseignements et audio · Bibliothèque · Publications)
└─ Qui sommes-nous        (Tradition et histoire · Enseignants · Accompagnateurs laïcs ·
                           Actualités · Contact)

Barre du haut (toujours visible) : choix de la langue · recherche · bouton « Nous soutenir »
Pied de page : contact et adresses · newsletter · Nous soutenir · vie privée et cookies · login bénévoles
Créé automatiquement : une page par événement (avec bouton d'inscription) et par enseignant
```

## 4. Qu'est-ce qui se trouve où, et pour qui ?
| Partie | Contenu | Surtout pour |
|---|---|---|
| **Accueil** | Courte présentation de qui nous sommes, une grande photo de Dhammaramsi, le bouton « Première fois ? », le bloc « Prochaines activités », le choix par format (soirée / journée / week-end / retraite), l'inscription à la newsletter | Tout le monde |
| **Agenda** | Toutes les activités sous forme de liste ou de calendrier mensuel, avec des filtres (type, langue, lieu, enseignant), « Ajouter à mon agenda » et l'abonnement à l'agenda (voir D8) | Méditants réguliers, toute personne qui cherche une date |
| **Méditer avec nous** | Par format, une page avec explication, prix, lieu, et automatiquement les prochaines dates de l'agenda | Toute personne qui veut participer |
| ↳ Séances hebdomadaires | Soirées par lieu (Bruxelles – Montgomery, Boitsfort, …) et en ligne | Ceux qui veulent méditer près de chez eux |
| ↳ Journées de méditation | Journées de retraite, aussi pour débutants, et les **journées veyyavacca** : les activités de ces journées sont une occasion idéale de pratiquer la méditation pendant les activités quotidiennes | Ceux qui veulent découvrir, ceux qui veulent pratiquer la méditation dans la vie quotidienne |
| ↳ Week-ends | Week-ends intensifs et le week-end d'étude et de méditation | Ceux qui ont déjà un peu d'expérience |
| ↳ Retraites intensives | Toutes les retraites plus longues. Explication des types (Mahasi, Abhidhamma, Sutta, Metta, self-retraite) et un filtre par type | Méditants expérimentés |
| ↳ Séjour personnel | Séjours individuels et méditatifs à Dhammaramsi | Ceux qui veulent venir à leur propre rythme |
| ↳ Jeunes et enfants | Stages pour jeunes, la journée pour enfants | Parents, jeunes |
| **Première fois ?** | Qu'est-ce que la Vipassana (aussi : pas seulement Goenka, ouvert à tous), comment se déroule une retraite, infos pratiques (quoi apporter, règles de vie, repas), les prix et le principe du dāna, comment s'inscrire, questions fréquentes | Nouveaux venus |
| **Dhammaramsi** | Le centre, l'hébergement (chambres, dortoirs), comment s'y rendre (train, voiture), photos du centre et des environs | Participants aux journées, week-ends et retraites |
| **Ressources du Dhamma** | Enseignements et audio (filtrables par enseignant), la bibliothèque, les publications | Ceux qui veulent approfondir leur étude |
| **Qui sommes-nous** | Tradition et histoire, les enseignants (chacun avec sa propre page), les accompagnateurs laïcs, les actualités, contact | Ceux qui veulent savoir qui nous sommes |
| **Nous soutenir** (barre du haut et pied de page) | Dons et dāna, bénévolat (avec un lien vers les journées veyyavacca sous Journées de méditation) | Ceux qui veulent aider |
| **Login bénévoles** (pied de page) | Informations internes par retraite (directeur de retraite, cuisine, traducteur, …), voir R11 | Bénévoles |

## 5. Parcours typiques des visiteurs
| Visiteur | Parcours | Clics |
|---|---|---|
| Nouveau venu | Accueil → « Première fois ? » → « Comment se déroule une retraite ? » → bouton « Voir les prochaines journées de méditation » → événement → S'inscrire | 4–5 |
| Méditant régulier | Accueil → bloc « Prochaines activités » → événement → S'inscrire | 2–3 |
| Quelqu'un qui cherche une date | Agenda → filtre (p. ex. « Week-ends ») → événement → S'inscrire | 3 |
| Quelqu'un qui cherche un enseignement | Ressources du Dhamma → Enseignements et audio → filtre par enseignant | 2–3 |
| Quelqu'un qui veut aider | bouton « Nous soutenir » (toujours visible) | 1 |

## 6. Anciens éléments de menu → nouvelle place
Ce tableau aide lors du déménagement du contenu. Chaque ancienne adresse devra plus tard **rediriger** (*redirection 301*) vers la nouvelle page, pour que les visiteurs et Google n'arrivent pas sur une « page introuvable ». C'est important pour la position dans Google (R15).

| Élément de menu actuel (FR / NL) | Nouvelle place |
|---|---|
| Actualités / Nieuws | Qui sommes-nous › Actualités |
| Historique / Geschiedenis | Qui sommes-nous › Tradition et histoire |
| Centre Dhammaramsi / Dhammaramsi Centrum | Dhammaramsi › Le centre |
| Nos enseignants / Onze leraren | Qui sommes-nous › Enseignants (+ une page par enseignant) |
| Accompagnateurs laïcs / Lekenbegeleiders | Qui sommes-nous › Accompagnateurs laïcs |
| La méditation Vipassana / Vipassana meditatie | Première fois ? › Qu'est-ce que la Vipassana ? |
| Retraites Mahasi / Mahasi retraites | Méditer avec nous › Retraites intensives (explication du type + filtre) |
| Retraites Abhidhamma / Abhidhamma retraites | Méditer avec nous › Retraites intensives (idem) |
| Retraites suttas et méditation / Sutta retraite | Méditer avec nous › Retraites intensives (idem) |
| Retraites Metta / Metta retraites | Méditer avec nous › Retraites intensives (idem) |
| Photos / Beelden | Dhammaramsi › Photos |
| Agenda / Agenda 2027 | Agenda |
| Retraites intensives / Intensieve retraites | Méditer avec nous › Retraites intensives |
| Weekends intensifs / Intensieve weekends | Méditer avec nous › Week-ends |
| Weekend d'étude et de méditation / Meditatie en studie weekend | Méditer avec nous › Week-ends |
| Journées intensives / Dag programma meditatie | Méditer avec nous › Journées de méditation |
| Stages pour jeunes / Cursus voor jongeren | Méditer avec nous › Jeunes et enfants |
| Familiarisation aux bases de la culture bouddhiste (enfants) / Kennismaking … (dag voor kinderen) | Méditer avec nous › Jeunes et enfants |
| Séjours individuels / Individuele verblijven | Méditer avec nous › Séjour personnel |
| Séjours méditatifs / Meditatie verblijven | Méditer avec nous › Séjour personnel |
| Soirées hebdomadaires / Wekelijkse sessies | Méditer avec nous › Séances hebdomadaires |
| Soirées en ligne / Online sessies | Méditer avec nous › Séances hebdomadaires (en ligne) |
| Journées veyyavacca / Veyyavacca dagen | Méditer avec nous › Journées de méditation (pratiquer la méditation pendant les activités quotidiennes) |
| Bibliothèque / Bibliotheek | Ressources du Dhamma › Bibliothèque |
| Publications / Publicaties | Ressources du Dhamma › Publications |
| Enseignements audio / Lezingen | Ressources du Dhamma › Enseignements et audio |
| Contact | Qui sommes-nous › Contact (+ pied de page) |
| Don/Bénévolat (pied de page) | Nous soutenir (barre du haut + pied de page) |
| Politique de confidentialité / Privacybeleid (pied de page) | Pied de page › Vie privée et cookies |
| Pages de retraite séparées (p. ex. Retraite de Carnaval, Lenteretraite, Zomerretraite) | Pages d'événement automatiques dans l'agenda |

## 7. Encore à discuter
- **Les noms des éléments de menu** dans chaque langue (p. ex. « Mediteren met ons » / « Méditer avec nous » / « Meditate with us »). De préférence des mots courts et simples, vérifiés par des locuteurs natifs (voir aussi la remarque sur les mots-clés par langue dans 03).
- **Garde-t-on la version allemande ?** (question ouverte 8 dans [06 – Questions ouvertes](06-open-questions.md))
- **Les « Actualités » sont-elles encore nécessaires**, ou l'agenda et la newsletter suffisent-ils ?
- **Quels lieux** figurent sous les séances hebdomadaires (Bruxelles – Montgomery, Boitsfort, Liège ?, en ligne) ?
- **Que faire des anciennes pages de retraite** des années précédentes : les archiver, les rediriger ou les supprimer ?
- **Tests avec de vrais utilisateurs** (étape 6 dans [07 – Méthode de travail](07-way-of-working.md)) : demander à quelques personnes (un nouveau venu, un méditant régulier, un bénévole) d'accomplir une tâche, p. ex. « Trouvez la prochaine journée de méditation et inscrivez-vous », et observer où elles bloquent.
