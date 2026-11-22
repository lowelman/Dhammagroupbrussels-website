# 01 – Situation actuelle

> Analyse de https://dhammagroupbrussels.be/ au 2026-11-20. Ajoutez vos constatations ci-dessous, avec la source et la date.

## Technologie
- **CMS :** WordPress.
- **Thème :** le thème « Rara » (mentionné dans le pied de page). Look daté, mauvaise expérience sur mobile.
- **Langues :** français, néerlandais, anglais, allemand (sélecteur de langue). Probablement géré par un plugin multilingue (WPML ou Polylang – à confirmer). Le site néerlandais a une autre structure de menu et d'autres URL que le site français.
- **Autres plugins (déduits) :** Jetpack (CDN pour les images), un plugin de cookies (la bannière néerlandaise affiche un espace réservé cassé `[cookies_policy_link]`).
- **Les commentaires** sont activés sur la page d'accueil (probablement inutile).
- **Hébergement / accès administrateur :** inconnu → voir [06 – Questions ouvertes](06-open-questions.md).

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
