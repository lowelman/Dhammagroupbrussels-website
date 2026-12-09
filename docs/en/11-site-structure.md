# 11 – Structure of the new website

> Status: **proposal for discussion** (LH, 2026-12-09). Not a decision yet. Comments and alternatives are welcome (see [07 – Way of working](07-way-of-working.md)).

## 1. Why a new structure?
The current menu is large and deep (see "Site structure" in [01 – Current situation](01-current-situation.md)):
- 7 main items, with 6 to 9 sub-items each under "À propos" and "Retraites";
- a separate page per type of retreat (Mahasi, Abhidhamma, Sutta, Metta, …);
- activities spread over "Retraites", "Activités" and a hand-typed agenda.

As a result, visitors find it hard to locate the page they are looking for. This conflicts with requirement **R2** (only a few clicks to the registration button) and **R18** (easy to maintain) in [02 – Goals and requirements](02-goals-and-requirements.md).

## 2. Principles
1. **Organised around what the visitor wants to do**, not around how the association is organised internally.
2. **At most 6 main items** in the menu and **at most 2 levels** deep.
3. **Activities by format**: evening, day, weekend, retreat. This way visitors see straight away that vipassana is not only possible in a long retreat (idea A-7 in [03 – Ideas](03-ideas.md)). The **type** of retreat (Mahasi, Abhidhamma, Sutta, Metta, self-retreat) becomes a **category or filter**, not a separate menu item.
4. **One source per activity**: each event is entered once in the calendar plugin and automatically appears in the agenda, on the right offer page and on the homepage (D8 in [05 – Decisions](05-decisions.md)).
5. **A clear entry point for newcomers**: "First time?" (target group "newcomers" in 02; ideas A-9 and A-14e in 03).
6. **Every page has one fixed place**, and the structure is **the same in all languages**.
7. **Internal information for volunteers is behind a login** (R11), not in the public menu.

## 3. The structure in one drawing
```mermaid
flowchart TD
    HOME["Home"]
    HOME --> AG["Agenda"]
    HOME --> MED["Meditate with us"]
    HOME --> EK["First time?"]
    HOME --> DR["Dhammaramsi"]
    HOME --> BR["Dhamma resources"]
    HOME --> OV["About us"]

    MED --> M1["Weekly sessions"]
    MED --> M2["Meditation days"]
    MED --> M3["Weekends"]
    MED --> M4["Intensive retreats"]
    MED --> M5["Personal stay"]
    MED --> M6["Young people and children"]

    EK --> E1["What is Vipassana?"]
    EK --> E2["What happens during a retreat?"]
    EK --> E3["Practical information"]
    EK --> E4["Prices and dāna"]
    EK --> E5["How to register?"]
    EK --> E6["Frequently asked questions"]

    DR --> D1["The centre"]
    DR --> D2["Accommodation"]
    DR --> D3["How to get there"]
    DR --> D4["Photos"]

    BR --> B1["Talks and audio"]
    BR --> B2["Library"]
    BR --> B3["Publications"]

    OV --> O1["Tradition and history"]
    OV --> O2["Teachers"]
    OV --> O3["Lay meditation advisors"]
    OV --> O4["News"]
    OV --> O5["Contact"]

    AG -.-> EV["Page per event with registration button"]
    M1 -.-> EV
    M2 -.-> EV
    M3 -.-> EV
    M4 -.-> EV
```

The same structure as text:
```
Home
├─ Agenda                 (list + month, filters type/language/location, "subscribe")
├─ Meditate with us       (the offer, by format)
│   ├─ Weekly sessions    (Brussels, Boitsfort, Liège?, online)
│   ├─ Meditation days    (incl. veyyavacca days)
│   ├─ Weekends           (intensive, study and meditation)
│   ├─ Intensive retreats (filter: Mahasi, Abhidhamma, Sutta, Metta, self-retreat)
│   ├─ Personal stay      (individual and meditative stays)
│   └─ Young people and children
├─ First time?            (What is Vipassana · What happens during a retreat · Practical ·
│                          Prices and dāna · How to register · Frequently asked questions)
├─ Dhammaramsi            (The centre · Accommodation · How to get there · Photos)
├─ Dhamma resources       (Talks and audio · Library · Publications)
└─ About us               (Tradition and history · Teachers · Lay meditation advisors ·
                           News · Contact)

Top bar (always visible): language choice · search · "Support us" button
Footer: contact and addresses · newsletter · Support us · privacy and cookies · volunteer login
Generated automatically: one page per event (with registration button) and per teacher
```

## 4. What goes where, and for whom?
| Section | What is on it | Mainly for |
|---|---|---|
| **Home** | Short explanation of who we are, a large photo of Dhammaramsi, the "First time?" button, the "Upcoming activities" block, the choice by format (evening / day / weekend / retreat), newsletter sign-up | Everyone |
| **Agenda** | All activities as a list or monthly calendar, with filters (type, language, location, teacher), "Add to my calendar" and subscribing to the agenda (see D8) | Regular meditators, anyone looking for a date |
| **Meditate with us** | Per format a page with explanation, price, location, and automatically the upcoming dates from the agenda | Everyone who wants to take part |
| ↳ Weekly sessions | Evenings per location (Brussels – Montgomery, Boitsfort, …) and online | People who want to meditate close to home |
| ↳ Meditation days | Day retreats, also for beginners, and the **veyyavacca days**: the activities on those days are an ideal opportunity to practise meditation during daily activities | People who want to try it out, people who want to practise meditation in daily life |
| ↳ Weekends | Intensive weekends and the study and meditation weekend | People with some experience |
| ↳ Intensive retreats | All longer retreats. Explanation of the types (Mahasi, Abhidhamma, Sutta, Metta, self-retreat) and a filter per type | Experienced meditators |
| ↳ Personal stay | Individual and meditative stays at Dhammaramsi | People who want to come at their own pace |
| ↳ Young people and children | Courses for young people, the day for children | Parents, young people |
| **First time?** | What is Vipassana (also: not only Goenka, open to everyone), what happens during a retreat, practical information (what to bring, rules of conduct, food), prices and the principle of dāna, how to register, frequently asked questions | Newcomers |
| **Dhammaramsi** | The centre, the accommodation (rooms, dormitories), how to get there (train, car), photos of the centre and its surroundings | Participants in days, weekends and retreats |
| **Dhamma resources** | Talks and audio (filterable by teacher), the library, publications | People who want to study further |
| **About us** | Tradition and history, the teachers (each with their own page), the lay meditation advisors, news, contact | People who want to know who we are |
| **Support us** (top bar and footer) | Donations and dāna, volunteering (with a link to the veyyavacca days under Meditation days) | People who want to help |
| **Volunteer login** (footer) | Internal information per retreat (retreat director, kitchen, translator, …), see R11 | Volunteers |

## 5. Typical visitor routes
| Visitor | Route | Clicks |
|---|---|---|
| Newcomer | Home → "First time?" → "What happens during a retreat?" → button "See the upcoming meditation days" → event → Register | 4–5 |
| Regular meditator | Home → "Upcoming activities" block → event → Register | 2–3 |
| Someone looking for a date | Agenda → filter (e.g. "Weekends") → event → Register | 3 |
| Someone looking for a talk | Dhamma resources → Talks and audio → filter by teacher | 2–3 |
| Someone who wants to help | "Support us" button (always visible) | 1 |

## 6. Old menu items → new place
This table helps when moving the content. Every old address must later **redirect** (*301 redirect*) to the new page, so that visitors and Google do not end up on a "page not found". This is important for the position in Google (R15).

| Current menu item (FR / NL) | New place |
|---|---|
| Actualités / Nieuws | About us › News |
| Historique / Geschiedenis | About us › Tradition and history |
| Centre Dhammaramsi / Dhammaramsi Centrum | Dhammaramsi › The centre |
| Nos enseignants / Onze leraren | About us › Teachers (+ a page per teacher) |
| Accompagnateurs laïcs / Lekenbegeleiders | About us › Lay meditation advisors |
| La méditation Vipassana / Vipassana meditatie | First time? › What is Vipassana? |
| Retraites Mahasi / Mahasi retraites | Meditate with us › Intensive retreats (explanation of the type + filter) |
| Retraites Abhidhamma / Abhidhamma retraites | Meditate with us › Intensive retreats (idem) |
| Retraites suttas et méditation / Sutta retraite | Meditate with us › Intensive retreats (idem) |
| Retraites Metta / Metta retraites | Meditate with us › Intensive retreats (idem) |
| Photos / Beelden | Dhammaramsi › Photos |
| Agenda / Agenda 2027 | Agenda |
| Retraites intensives / Intensieve retraites | Meditate with us › Intensive retreats |
| Weekends intensifs / Intensieve weekends | Meditate with us › Weekends |
| Weekend d'étude et de méditation / Meditatie en studie weekend | Meditate with us › Weekends |
| Journées intensives / Dag programma meditatie | Meditate with us › Meditation days |
| Stages pour jeunes / Cursus voor jongeren | Meditate with us › Young people and children |
| Familiarisation aux bases de la culture bouddhiste (enfants) / Kennismaking … (dag voor kinderen) | Meditate with us › Young people and children |
| Séjours individuels / Individuele verblijven | Meditate with us › Personal stay |
| Séjours méditatifs / Meditatie verblijven | Meditate with us › Personal stay |
| Soirées hebdomadaires / Wekelijkse sessies | Meditate with us › Weekly sessions |
| Soirées en ligne / Online sessies | Meditate with us › Weekly sessions (online) |
| Journées veyyavacca / Veyyavacca dagen | Meditate with us › Meditation days (practising meditation during daily activities) |
| Bibliothèque / Bibliotheek | Dhamma resources › Library |
| Publications / Publicaties | Dhamma resources › Publications |
| Enseignements audio / Lezingen | Dhamma resources › Talks and audio |
| Contact | About us › Contact (+ footer) |
| Don/Bénévolat (footer) | Support us (top bar + footer) |
| Politique de confidentialité / Privacybeleid (footer) | Footer › Privacy and cookies |
| Separate retreat pages (e.g. Retraite de Carnaval, Lenteretraite, Zomerretraite) | Automatic event pages in the agenda |

## 7. Still to discuss
- **Names of the menu items** in each language (e.g. "Mediteren met ons" / « Méditer avec nous » / "Meditate with us"). Preferably short, ordinary words, checked by native speakers (see also the note about keywords per language in 03).
- **Do we keep the German version?** (open question 8 in [06 – Open questions](06-open-questions.md))
- **Is "News" still needed**, or are the agenda and the newsletter enough?
- **Which locations** go under weekly sessions (Brussels – Montgomery, Boitsfort, Liège?, online)?
- **What about old retreat pages** from previous years: archive, redirect or delete?
- **Testing with real users** (step 6 in [07 – Way of working](07-way-of-working.md)): let a few people (a newcomer, a regular meditator, a volunteer) carry out a task, e.g. "Find the next meditation day and register", and see where they get stuck.
