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
- **Laravel** (PHP framework): detailed comparison with WordPress, including the long-term limitations of WordPress, in [10 – WordPress or Laravel?](10-wordpress-vs-laravel.md). *(2026-12-04)*

## Building blocks (proposal)
| Need | Option(s) | Notes |
|---|---|---|
| Modern, responsive look | A lightweight block theme: Kadence, GeneratePress, Astra or Twenty Twenty-Five | Replaces the Rara theme. Uses the WordPress block editor. |
| Clear structure and navigation | A simpler menu (max. 6 main items, 2 levels), organised around what the visitor wants to do | R2. Proposal in [11 – Structure of the new website](11-site-structure.md) *(2026-12-09)* |
| Agenda | *The Events Calendar* or *Events Manager* | Structured events (date, location, teacher, language, price), list/month views, filters, ICS export / "add to calendar" (R3–R5) |
| Registration + payment | 1) *Events Manager Pro* (bookings built into the agenda) · 2) *WooCommerce* + bookings extension · 3) form plugin (*Fluent Forms* / *Gravity Forms*) | To compare on: price variants, capacity per category, approval flow, waiting list |
| Payment provider | **Mollie** (Belgian: Bancontact, Payconiq, cards, bank transfer) – alternatively Stripe | Mollie has plugins for WooCommerce, Gravity Forms, Fluent Forms, … |
| Multilingual | *Polylang* (already installed, free version) or *WPML* | Plus AI / DeepL translation help. *Ray Enterprise Translation* (automatic translation via the cloud) is also installed now: to check how well it works and what it costs. |
| Internal volunteer info | WordPress user accounts with a "volunteer" role + fields only shown to logged-in users | R11. On the current site, *PublishPress Capabilities* (roles and permissions) and *PublishPress Permissions* (access per page) are already active; they may be usable for this. First check what is currently configured with them. |
| Newsletter | Keep Mailchimp, add a sign-up form | R14 |
| SEO | *Yoast SEO* or *Rank Math* | R15. Yoast SEO is already installed on the current site, but switched off. |
| Audio / Dhamma talks | Media library + audio player block or a podcast plugin | R16. The existing content of **Bibliotheque** and **Audiotheque** must be moved along; first find out where these content types come from (theme, custom code or *must-use plugin*), because with a new theme they could otherwise "disappear". |
| Backups | *UpdraftPlus* (already active) | R19. Automatic schedule, copy outside the server (e.g. Google Drive). |
| Security and maintenance | Recent PHP version, automatic updates, a firewall (now *BBQ Firewall*) | R19. The current PHP version is too old for some plugin updates. |

## Key requirements for registration (from [03 – Ideas](03-ideas.md))
- **Manual approval** of registrations by the registration coordinator, made as automatic as possible (e.g. one click "approve" → participant automatically gets a payment link + practical info). Option: automatic approval for people who have already done a retreat.
- **Capacity per category**: e.g. gender × room type (single / dormitory) × duration (weekend, 8 days, …). Today this is managed in the "Tableau de Pascal" → to be studied.
- **Price variants** and the dāna / free contribution model for teaching.
- **Bank transfer** as alternative to online payment.
- Reminder / follow-up of the number of registrations (e.g. 10 = low, 15 = OK, 20 = good).
- **Detect newcomers** at registration and send them a separate e-mail with more explanation, to which they can reply (no no-reply). *(see [03 – Ideas](03-ideas.md), 2026-12-04)*
- **Automatic e-mails** based on the registration data: reminder before the retreat, payment reminder for those who have not paid yet, etc. This also requires an *SMTP plugin*, so that the e-mails do not end up in spam (see open question 31 in [06 – Open questions](06-open-questions.md)). *(2026-12-04)*

These requirements are the most complex part of the project. The choice of registration plugin will depend on them, so we will test 2–3 options on a test site before deciding.

Provisional preference: an existing plugin + a small custom extension for what does not exist anywhere (mainly the occupancy logic). Still to be studied and discussed further: see D9 in [05 – Decisions](05-decisions.md) and chapter 6 in [10 – WordPress or Laravel?](10-wordpress-vs-laravel.md). *(2026-12-04)*

## Environments
- **Local development** on the developer's computer (with Docker, see below).
- **Staging / test site**: a copy of the site to test changes before they go live. Many hosting providers offer this.
- **Production**: the live site.

## Building while the current site keeps running
**Can the new site be built with the same existing account, while the current site stays online until the new one is ready?**

**Yes.** That is actually the usual way of working. Important: we do **not** build **in the same WordPress installation** as the live site, but in a **separate copy** within the same hosting or WordPress account. Visitors keep seeing the current site the whole time.

Possible approaches (which one is possible depends on the type of hosting → see open question 5 in [06 – Open questions](06-open-questions.md)):

> **Current hosting (2026-11-29):** own hosting package at **Hetzner** (managed via konsoleH). Hetzner web hosting probably has **no one-click staging function**, so approach 2 (subdomain) is then the most obvious choice, possibly combined with approach 3. Still to check in konsoleH.

| Approach | How | Remarks |
|---|---|---|
| **1. Staging site from the hosting provider** (preferred) | Many hosting providers (and WordPress.com from the Business plan up) create a copy of the site on a separate test address with one click. We build the new site there. At launch, the staging site is "pushed" to the live site with one click. | Simplest; database and files are transferred in one go. |
| **2. Second WordPress installation on a subdomain** | E.g. `nieuw.dhammagroupbrussels.be` on the same hosting plan. At launch, the new site is moved to the main domain (with a migration plugin, e.g. *Duplicator*, *All-in-One WP Migration* or *WP Migrate*). | Possible with almost any hosting plan. When moving, the addresses (URLs) in the database must be updated; the migration plugins do this automatically. |
| **3. Build locally (Docker), then transfer** | First build on your own computer, then bring it to the staging site or subdomain with a migration plugin to test together. | Combines well with 1 or 2 (see phase 4 in [07 – Way of working](07-way-of-working.md)). |

Not recommended: building the new site **in the live installation itself** (new theme, new plugins, new pages next to the old ones). Visitors would then see half-finished changes, plugins could break the current site, and old and new content would get mixed up.

Points of attention:
- **Shield the test site**: with a password and "discourage search engines from indexing", so that Google does not pick up the test site as duplicate content and visitors do not end up there by accident.
- **Content that changes on the old site in the meantime** (e.g. new agenda items) must also be added to the new site. An agreement is needed: a **content freeze** on the old site shortly before launch, or copying the latest changes over manually.
- **Test payments** in the *test mode* of the payment provider (e.g. Mollie), so that no real payments are made.
- **Back up** the current site just before launch, so we can go back if something goes wrong.
- **Redirect old URLs** to the new pages at launch, to keep the Google ranking.
- Plugins or themes with a paid **licence** are sometimes tied to one domain; check whether the licence also works on the staging site/subdomain.
- **PHP version**: the current server runs a PHP version that is too old. The new site (new theme, recent plugins) needs a recent version. Arrange this with the hosting provider first. **Very urgent**, also for the security of the current site; make a fresh backup just before the update (see [01 – Current situation](01-current-situation.md)).
- **Do not carry over unnecessary plugins**: the new site starts with a clean list. Of the current 18 plugins, we only take along what is still needed (e.g. Classic Editor, Advanced Editor Tools and Query Monitor are probably no longer needed with a block theme).

## Docker for local development
For local WordPress development, **two containers** are the best choice:
1. **WordPress** (PHP + web server)
2. **Database** (MariaDB or MySQL)

Why two: the database and the application are separate concerns. You can update or replace the WordPress container without losing data, and this is the standard way the official images are meant to be used. A tool like *docker compose* starts both together.

Lowie will set this up manually, step by step, when we start building.

## Open technical questions
See [06 – Open questions](06-open-questions.md): hosting, admin access, the PHP version, the origin of Bibliotheque and Audiotheque, the roles and restricted pages of PublishPress, the backups, the "Tableau de Pascal", the Google Calendar of Thu Huong.
