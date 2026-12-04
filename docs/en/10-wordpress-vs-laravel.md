# 10 – WordPress or Laravel?

> Status: **for discussion** (LH, 2026-12-04). Comparison to decide which platform the new website will be built on, before we start building.
>
> Starting point: **if everything we want can be done with WordPress, the preference goes to WordPress** (see also D5 in [05 – Decisions](05-decisions.md)). That is why this comparison also lists the **long-term limitations of WordPress**: where it may become a constraint later, and what we can do then.

## 1. What are they?
| | WordPress | Laravel |
|---|---|---|
| **Type** | A **CMS** (*content management system*): a ready-made system to manage a website, with an admin panel, an editor, users and thousands of *plugins* (extensions). | A **framework**: a toolbox for programmers to build a web application themselves. There is no ready-made website, editor or admin panel. |
| **Language** | PHP | PHP |
| **Who builds?** | Mainly **configuring and choosing plugins**, with some custom code now and then. | Almost everything is **programmed**. |
| **Comparison** | Buying a house and renovating it. | Having a house built on an empty plot. |

There is also an in-between form: a CMS built on Laravel (e.g. *Statamic* or *Twill*), or Laravel with a ready-made admin panel (e.g. *Filament*). These reduce the work, but it remains a custom project that needs a developer.

## 2. What must the new website be able to do, and how do you do it?
Based on the requirements in [02 – Goals and requirements](02-goals-and-requirements.md), [04 – Technology and architecture](04-technology-and-architecture.md) and [09 – Registration and occupancy](09-registration-and-occupancy.md).

Legend: ✅ possible with existing plugins or packages · 🟡 possible, but with limitations, compromises or some custom code · 🔧 must be (largely) built ourselves

| Need | WordPress | Laravel |
|---|---|---|
| Modern, responsive site (R1, R2) | ✅ Theme (e.g. Kadence, GeneratePress) | 🔧 Design and build it ourselves |
| Pages and texts editable by volunteers without technical knowledge (R18) | ✅ Built-in editor, WordPress's strongest asset | 🟡 Admin panel (e.g. Filament) or Statamic. An editor as simple as WordPress's takes a lot of work. |
| Agenda with structured events, filters, ICS / "add to calendar" (R3–R5, D8) | ✅ *The Events Calendar* or *Events Manager* | 🔧 Build it ourselves (packages exist for ICS) |
| Multilingual FR / NL / EN (/ DE) (R12) | ✅ *Polylang* (already in use) or *WPML* | 🟡 Packages exist (e.g. *spatie/laravel-translatable*), but translation management for volunteers has to be built |
| Online payment with Mollie + bank transfer (R7) | ✅ Mollie plugins for WooCommerce and form plugins | ✅ Official Mollie package for Laravel; the rest (payment status, following up transfers) built ourselves |
| Registration form per event (R6) | ✅ Booking or form plugin | 🔧 Build it ourselves |
| Price variants, dāna / free contribution (R8) | 🟡 Possible with most booking plugins; the dāna logic must fit what the plugin allows | 🔧 Build it ourselves, exactly as wanted |
| **Capacity per gender × room type, per night, partial stays, bed assignment** (R9, [09](09-registration-and-occupancy.md)) | 🟡 **The weak point.** Probably no standard plugin can fully do this (certainly not "per bed and per night", K1c). Solution: a simpler design choice (e.g. K1a/K2b) or a small custom plugin on top of the booking plugin. | ✅ **Laravel's strongest asset.** Can be built exactly to measure, with its own database for beds, nights and categories. But a lot of work. |
| Manual approval with one click → automatic payment link (R10) | 🟡 Some booking plugins have an approval step; the exact flow depends on the plugin | 🔧 Build it ourselves, exactly as wanted |
| Detect newcomers + separate e-mail they can reply to ([03](03-ideas.md)) | 🟡 A question in the form + conditional e-mail is possible with most form and booking plugins. Detecting via earlier registrations requires custom code. | ✅ Easy to build |
| Automatic reminder e-mails (retreat, payment) ([03](03-ideas.md)) | 🟡 Possible with plugins (e.g. automation plugins such as *FluentCRM* or *AutomatorWP*) or custom code. Note: *WP-Cron* (the built-in scheduler) only runs when there are visitors → set up a real *cron job* on the server. | ✅ Built in: scheduled tasks (*scheduler*), queues and e-mail templates |
| Internal information for volunteers only (R11) | ✅ User roles (*PublishPress* is already installed) | ✅ Built-in authentication and permissions |
| Overviews for the coordinator (occupancy per night, payments, export) ([09](09-registration-and-occupancy.md) §5) | 🟡 Basic overviews in the plugin; specific overviews require custom code | ✅ Fully custom |
| Newsletter (R14) | ✅ Mailchimp plugin | ✅ Mailchimp package |
| SEO (R15) | ✅ *Yoast SEO* or *Rank Math*: everything ready-made | 🟡 Handle it ourselves (titles, sitemap, structured data): possible, but nothing is automatic |
| Library and Dhamma talks (R16) | ✅ Existing content stays in WordPress | 🔧 **Migrate** everything (about 1,000 pages, audio, library records) to a new system |
| GDPR and cookie banner (R17) | ✅ Plugins | 🟡 Build it in ourselves |
| Secure and maintained (R19) | 🟡 Many plugins = many updates; plugins are a favourite target of hackers | 🟡 Smaller attack surface, but every update of Laravel and its packages has to be carried out and tested by a developer |

**Conclusion of the table:** almost everything can be done with WordPress, most of it even without programming. The only really difficult part is the **registration system with occupancy per night and per bed**. That is exactly where Laravel is strong, but it is only one part of the website.

## 3. Pros and cons

### WordPress
**Pros**
- **Volunteers can edit themselves**: pages, agenda, texts and photos, without a programmer (R18). Many people already know WordPress.
- **The current site already runs on WordPress**: about 1,000 pages, the library, the audio and the URLs (important for the position in Google) are kept. No big migration.
- **Fast results**: most components are plugins that you install and configure.
- **Cheap**: runs on the current hosting package at Hetzner. Paid plugins usually cost tens to a few hundred euros per year.
- **Not dependent on one person**: there are many WordPress developers and volunteers; someone else can take over.
- **SEO, multilingualism, cookies, backups**: all ready-made.

**Cons**
- **The registration system has to fit what a plugin can do.** The complex occupancy rules (see [09](09-registration-and-occupancy.md)) require compromises or custom code.
- **Dependent on plugins from other companies**: a plugin can become more expensive, be discontinued, or stop working with another plugin after an update.
- **Maintenance and security**: every plugin has to be kept up to date. The current site shows what happens when that does not happen (outdated PHP, blocked updates).
- **Many plugins = slower site** and a higher chance of conflicts.
- **Harder to test and manage in Git**: many settings are stored in the database, not in files (see question 29 in [06 – Open questions](06-open-questions.md)).

### Laravel
**Pros**
- **Fully custom**: the registration system can do exactly what we want (per bed, per night, partial stays, approval, newcomers, overviews).
- **Strong in automation**: scheduled tasks, queues and e-mails are built in.
- **Clean data model**: registrations, beds and payments in their own clear tables. Easy for reports and export.
- **No dependency on dozens of plugins**: smaller attack surface, fewer conflicts.
- **Easy to test and manage in Git**: all code and structure are in files; works well with Docker.

**Cons**
- **Everything has to be built**: including what WordPress offers for free (editor, agenda, multilingualism, SEO, cookie banner, media library). That is months of work.
- **Big migration**: all existing content (about 1,000 pages, library, audio) has to be transferred, with a risk of losing the position in Google if URLs change.
- **Strongly dependent on one developer**: every new feature or change (even small ones) requires a programmer. If that person stops, it is hard to find someone to take over the custom work.
- **Volunteers can do less themselves**: unless a lot of time is invested in a user-friendly admin panel.
- **Heavier hosting**: Laravel needs, among other things, *Composer*, a *cron job* for scheduled tasks and a *queue worker* (a process that is always running). On an ordinary web hosting package this may be limited; often a VPS (own virtual server) or a paid service (e.g. *Laravel Forge* or *Laravel Cloud*) is needed → more costs and more administration.
- **Updates**: roughly every year a new major version of Laravel is released. Each version gets about two years of security updates; after that a developer has to upgrade the site.

## 4. Long-term limitations of WordPress
If we choose WordPress, we need to know these limitations so that we can monitor them consciously:

1. **The registration system may outgrow WordPress.** If later we want more than a plugin can do (e.g. automatic bed assignment per night, a personal account per participant with history, an app, a link to the accounting), it becomes more and more custom work on top of a plugin that was not made for it.
2. **Dependency on the chosen booking plugin.** The registration data is stored in that plugin's format. Switching to another plugin or system may be difficult later.
3. **WordPress's data structure is not made for bookings.** WordPress stores everything as "posts" with separate extra fields. For complex overviews (occupancy per night, per dormitory, per gender) this becomes slow and cumbersome.
4. **Costs can add up.** Every paid plugin has an annual licence. With 3–5 paid plugins, this adds up.
5. **Maintenance remains necessary.** A WordPress site with many plugins is never "finished": someone has to follow up updates, check backups and fix problems after updates.
6. **Automation depends on plugins.** Complex e-mail rules ("send a reminder 7 days before the retreat, only to those who are approved but have not paid yet") may clash with what a plugin allows.

**How do we limit these risks?**
- **Choose plugins with a large user base** and an active development team; as few plugins as possible.
- **Put our own customisations in one custom plugin** (not in the theme or scattered over the site), and keep it in Git.
- **Make sure the registration data can be exported** (e.g. CSV), so that we can switch later.
- **Keep the door open for a "hybrid" solution** (see 5).

## 5. A middle way for later: hybrid
If the registration system becomes too complex for WordPress in the future, the whole site does not have to switch:
- **WordPress stays for the content**: pages, agenda, library, audio, SEO, multilingualism. Volunteers keep editing everything themselves.
- **Only the registration system becomes a separate application** (e.g. in Laravel), on a subdomain such as `inschrijven.dhammagroupbrussels.be`. The agenda in WordPress links to the registration form in that application.

This way each part gets the platform that suits it best. This is only needed if WordPress really falls short; it is not a starting point.

## 6. A custom registration plugin?
> **Provisional preference: option B** (see D9 in [05 – Decisions](05-decisions.md), status *Proposed*). This still needs to be **studied and discussed further** before we make a final choice. *(LH, 2026-12-04)*

### 6.1 How difficult is a custom plugin?
Making a simple WordPress plugin is not difficult. The registration system from [09 – Registration and occupancy](09-registration-and-occupancy.md), however, is a substantial piece of software. Difficulty per component:

| Component | Difficulty | Why |
|---|---|---|
| Registration form with fields and checks | 🟢 Easy | Standard work; but pay attention to security (validating input, protection against misuse of the form) |
| Own tables in the database (registrations, beds, nights) | 🟡 Medium | Thinking the data model through properly is the most important work; mistakes are hard to fix later |
| **Capacity per gender × room type, per night, partial stays** | 🔴 Difficult | The heart of the system. Many edge cases (e.g. two people booking the last bed at the same time), thorough testing needed |
| Admin screens for the coordinator (overview per night, approving, moving, adjusting capacity) | 🟡–🔴 Medium to difficult | Many screens, and they must be simple enough for volunteers |
| Payment with Mollie | 🟡 Medium | The *webhook* (Mollie notifies the site when payment has been made), failed or refunded payments, bank transfers |
| Detecting newcomers + separate e-mail | 🟢 Easy | Question in the form and/or looking up the e-mail address in earlier registrations |
| Automatic reminder e-mails | 🟡 Medium | Scheduling with a real *cron job*, and an SMTP plugin so that the e-mails do not end up in spam (see question 31 in [06 – Open questions](06-open-questions.md)) |
| Multilingualism (FR/NL/EN) of form and e-mails | 🟡 Medium | Making all texts translatable, working together with Polylang |
| GDPR / privacy | 🟡 Medium | Securing personal data, exporting and deleting it on request, retention period |
| Long-term maintenance | 🟡 Ongoing | With every new version of WordPress or PHP, checking whether the plugin still works |

Rough estimate for the **complete** system: for an experienced WordPress developer, more likely weeks to a few months than days. With AI assistance it is feasible, but someone has to understand, test and maintain the system. It involves personal data and payments, so mistakes are not harmless.

### 6.2 Three approaches
| Approach | What do we build ourselves? | Assessment |
|---|---|---|
| **A. Everything in a custom plugin** | Everything from the table in 6.1 | Most freedom, but most work, and strongly dependent on one developer |
| **B. Existing plugin + small custom extension** | Only what does not exist anywhere: mainly the **occupancy logic** (capacity per category and per night) and the **overview for the coordinator**. Form, payment (Mollie) and e-mails come from an existing form or booking plugin. | **Provisional preference** |
| **C. Only an existing plugin** | Nothing; the design choices from [09](09-registration-and-occupancy.md) become simpler (e.g. capacity per category for the whole retreat instead of per night) | Least work; probably does not achieve everything we want |

### 6.3 Why option B?
- We build **only the part that really does not exist anywhere**. Forms, payments and e-mails are solved problems; we leave those to a plugin maintained by others.
- The custom code stays **small**, so it is easier to understand, test and hand over.
- It fits the approach "own customisations in one custom plugin, kept in Git" (see 4).
- If the custom extension still becomes too big later, that is a signal to consider the hybrid solution (see 5).

### 6.4 Still to study and discuss
- **Which existing plugin** is the best basis? Can our own code "hook into" it properly? This is done via *hooks*: fixed points in a plugin where custom code can join in, e.g. "just before a registration is saved". Does the plugin offer enough hooks, and are they well documented?
- **Where is the data stored?** Does the plugin store the registrations in a form that our extension can read and supplement (e.g. occupancy per night), or do we need our own table next to the plugin's?
- **What if the plugin changes?** An update of the existing plugin can break our extension. How do we deal with that (test on the test site first)?
- **Who maintains the custom extension** in the long term, and how do we make sure more than one person understands it (documentation, code in Git)?
- **Which design choices** from [09](09-registration-and-occupancy.md) (K1–K6) determine how big the custom extension becomes?
- **Introduce it step by step?** E.g. first test a simple version (registration, approval, e-mails) for one retreat, alongside the current "Tableau de Pascal", and only then add occupancy per night.

Way of working: try out 2–3 candidate plugins on the test site with these questions in mind (see also 7).

## 7. Conclusion and advice
**Advice: WordPress**, in line with D5.
- Everything we want now can be done with WordPress. Most of it with existing plugins; for the registration system with occupancy (see [09](09-registration-and-occupancy.md)) probably with **compromises in the design choices** or a **small custom plugin** on top of an existing plugin (option B, provisional preference, see 6).
- WordPress suits a volunteer organisation better: volunteers can edit themselves, the existing content stays, costs remain low and the project does not depend on one programmer.
- Laravel is only clearly better for the registration system itself. That does not justify rebuilding the whole website.

**Condition:** we test this before deciding definitively. On the test site we try out 2–3 booking plugins against the hardest requirements from [09](09-registration-and-occupancy.md) (capacity per category, partial stays, approval, newcomers, reminder e-mails).

**Signals to reconsider** (then first consider the hybrid solution, see 5):
- none of the tested plugins meets the minimum requirements, not even with a simpler design choice;
- the custom code on top of the booking plugin becomes bigger than the plugin itself;
- the coordinators still have to transfer a lot manually (as today to the "Tableau de Pascal").

## 8. Still to decide
- Agreement with the advice (WordPress, with the hybrid solution as a fallback)? → if agreed, change D5 from "Proposed" to "Accepted" in [05 – Decisions](05-decisions.md).
- Which 2–3 booking plugins do we test? (see [04 – Technology and architecture](04-technology-and-architecture.md))
- Which design choices (K1–K6 in [09](09-registration-and-occupancy.md)) are we willing to simplify if a plugin cannot do it otherwise?
