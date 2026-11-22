# 01 – Current situation

> Analysis of https://dhammagroupbrussels.be/ as of 2026-11-20. Add findings below; keep the source and date.

## Technology
- **CMS:** WordPress.
- **Theme:** "Rara" theme (named in the footer). Dated look, poor mobile experience.
- **Languages:** French, Dutch, English, German (language switcher). Probably managed with a multilingual plugin (WPML or Polylang – to be confirmed). The Dutch site has a different menu structure and URLs than the French one.
- **Other plugins (inferred):** Jetpack (image CDN), a cookie-consent plugin (its Dutch banner shows a broken placeholder `[cookies_policy_link]`).
- **Comments** are enabled on the home page (probably not needed).
- **Hosting / admin access:** unknown → see [06 – Open questions](06-open-questions.md).

## Site structure (French menu)
- Actualités (News)
- À propos: history, Dhammaramsi centre, teachers, lay assistants, Vipassana, Mahasi/Abhidhamma/Metta retreats, photos
- Agenda
- Retreats: intensive retreats, intensive weekends, intensive days, youth retreats, individual stays, meditative stays
- Activities: weekly evenings, online evenings, veyyavacca days, children's day
- Resources: library, publications, audio teachings
- Contact
- Footer: donations / volunteering, privacy policy

The menu is large and deep. The full navigation appears twice in the page markup.

## Locations
- **Brussels – Montgomery** (rue de la Duchesse 2)
- **Dhammaramsi centre – Rivière** (Route de Floreffe 22), the main retreat centre
- **Boitsfort** (avenue Franklin Roosevelt 264)

## Agenda page
- One long hand-typed text page (~16,000 characters), with month headings and one line per event. No calendar plugin.
- Typical entry: `DD/MM – DD/MM: [event] guided by [teacher] … – REGISTRATION`.
- Location and price are usually **missing** from the agenda.
- Some entries are marked "to be confirmed".
- Links point to pages of old years (e.g. `abhidhammaretraite2020`, `herfstretraite-2025`).
- Stray text "2.12.0.0" appears at the top.
- No anchors or month navigation. Hard to read on a smartphone.

## Registration and payment
- Almost every event links to a separate **Google Form**. Some links are missing.
- **No online payment.** Payment by bank transfer.
- Prices are spread over different retreat pages, for example:
  - intensive retreats: €27/day (dormitory), €40/day (single room);
  - weekend: €50 (dormitory), €80 (single room);
  - day retreat: minimum €20;
  - teaching is offered freely; a donation (dāna) to the teacher is customary.
- Donations: standing order to the Dhamma Group asbl account (on the donation page).

## Retreat pages
- The retreat pages (e.g. https://dhammagroupbrussels.be/en/abhidhammaretreat/) contain information that is really only meant for, or useful to, the centre's internal staff (volunteers), not for visitors who want to take part in the retreat.
- This internal information is mixed in with the information for participants. That makes the page longer and more confusing for visitors.
- **Wanted:** split the information. The internal information should be visible only to volunteers, in a clearly separate box.

## Main problems (summary)
1. Outdated look, not mobile-friendly.
2. Too complex: large menu, too many steps to reach the registration button.
3. Agenda is unreadable text without structure (no location, price or filters).
4. Registration is scattered across Google Forms; no online payment; no overview of available places.
5. Translating content into 3–4 languages is a lot of manual work.
6. Small bugs: broken cookie text, stray text, outdated links.
7. Weak Google ranking (8th for "vipassana" in Flanders – see [03 – Ideas](03-ideas.md)).
8. Retreat pages mix internal information for volunteers with information for participants.
