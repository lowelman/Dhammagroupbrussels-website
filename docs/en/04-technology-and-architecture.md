# 04 – Technology and architecture

> Status: **exploration**. Nothing is decided yet unless it appears in [05 – Decisions](05-decisions.md).

## Can we stay with WordPress?
**Yes – recommended.** WordPress can do everything we need. The current problems come from the old theme and from how the content is organised (hand-typed agenda, Google Forms), not from WordPress itself.

Why WordPress fits:
- Non-technical volunteers can edit pages and events themselves (requirement R18).
- Existing content, URLs and Google ranking can be kept and improved.
- Large choice of plugins (extensions) for calendars, bookings, payments and translations.
- Cheap hosting; many people know it.

Alternatives considered (not recommended for now):
- **Custom-built site** (e.g. a modern JavaScript framework): maximum freedom, but needs a developer for every change → too dependent on one person.
- **Static site + external booking platform** (e.g. Eventbrite): fast and cheap, but volunteers can't easily edit, and external platforms charge fees and limit the approval process.

## Building blocks (proposal)
| Need | Option(s) | Notes |
|---|---|---|
| Modern, responsive look | A lightweight block theme: Kadence, GeneratePress, Astra or Twenty Twenty-Five | Replaces the Rara theme. Uses the WordPress block editor. |
| Agenda | *The Events Calendar* or *Events Manager* | Structured events (date, location, teacher, language, price), list/month views, filters, ICS export / "add to calendar" (R3–R5) |
| Registration + payment | 1) *Events Manager Pro* (bookings built into the agenda) · 2) *WooCommerce* + bookings extension · 3) form plugin (*Fluent Forms* / *Gravity Forms*) | To compare on: price variants, capacity per category, approval flow, waiting list |
| Payment provider | **Mollie** (Belgian: Bancontact, Payconiq, cards, bank transfer) – alternatively Stripe | Mollie has plugins for WooCommerce, Gravity Forms, Fluent Forms, … |
| Multilingual | *Polylang* or *WPML* (whichever is installed now) | Plus AI / DeepL translation help (e.g. DeepL integration in WPML, or a separate plugin) |
| Internal volunteer info | WordPress user accounts with a "volunteer" role + fields only shown to logged-in users | R11 |
| Newsletter | Keep Mailchimp, add a sign-up form | R14 |
| SEO | *Yoast SEO* or *Rank Math* | R15 |
| Audio / Dhamma talks | Media library + audio player block or a podcast plugin | R16 |

## Key requirements for registration (from [03 – Ideas](03-ideas.md))
- **Manual approval** of registrations by the registration coordinator, made as automatic as possible (e.g. one click "approve" → participant automatically gets a payment link + practical info). Option: automatic approval for people who have already done a retreat.
- **Capacity per category**: e.g. gender × room type (single / dormitory) × duration (weekend, 8 days, …). Today this is managed in the "Tableau de Pascal" → to be studied.
- **Price variants** and the dāna / free contribution model for teaching.
- **Bank transfer** as alternative to online payment.
- Reminder / follow-up of the number of registrations (e.g. 10 = low, 15 = OK, 20 = good).

These requirements are the most complex part of the project. The choice of registration plugin will depend on them, so we will test 2–3 options on a test site before deciding.

## Environments
- **Local development** on the developer's computer (with Docker, see below).
- **Staging / test site**: a copy of the site to test changes before they go live. Many hosting providers offer this.
- **Production**: the live site.

## Docker for local development
For local WordPress development, **two containers** are the best choice:
1. **WordPress** (PHP + web server)
2. **Database** (MariaDB or MySQL)

Why two: the database and the application are separate concerns. You can update or replace the WordPress container without losing data, and this is the standard way the official images are meant to be used. A tool like *docker compose* starts both together.

Lowie will set this up manually, step by step, when we start building.

## Open technical questions
See [06 – Open questions](06-open-questions.md): hosting, admin access, which multilingual plugin is installed, the "Tableau de Pascal", the Google Calendar of Thu Huong.
