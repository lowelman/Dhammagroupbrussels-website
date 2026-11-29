# 06 – Open questions

> Questions for the board, organisers and volunteers. Add the answer (with name and date) under the question, and move important answers to [05 – Decisions](05-decisions.md).

## Organisation
1. Who decides on the website (board, communication group, …)? Who gives the final approval?
2. What is the budget (hosting, paid plugins, payment fees, possibly a designer)?
3. Is there a deadline (e.g. before the 2027 retreat season)?
4. Who will maintain the content afterwards (agenda, pages, translations)?

## Current website
5. Where is the site hosted, and who has the login (hosting, domain name, WordPress admin)? Is it WordPress.com or a separate hosting plan (which provider and which plan)? Does it offer a **staging feature**, or can we create a **subdomain** with a second WordPress installation? (needed to build the new site while the current one keeps running, see [04 – Technology and architecture](04-technology-and-architecture.md))
   *(Partly answered, 2026-11-29: own hosting package at **Hetzner**, managed via konsoleH; Lowie has the login. See [01 – Current situation](01-current-situation.md). Still to check: which package and which term/price, whether a subdomain with a second WordPress installation is possible (Hetzner web hosting probably has no one-click staging function), where the domain name is registered, and who else has logins.)*
6. Which multilingual plugin is used (WPML or Polylang)? Is it a paid licence? *(Answered, 2026-11-28: Polylang, free version, see the plugin list in [01 – Current situation](01-current-situation.md). Still to check: whether the plugin "Ray Enterprise Translation" (automatic translation) is paid.)*
7. Are there statistics (Google Analytics, Jetpack stats) on visits? *(Partly answered, 2026-11-22: Jetpack Stats is active in the admin dashboard. Still to check: whether there is also Google Analytics, and which pages are visited most.)*
8. Does the site have to stay in 4 languages (FR, NL, EN, DE), or is German no longer needed?

## Registration and payment
9. What exactly is the **"Tableau de Pascal"**? Can we see it? Who uses it and how?
10. How does registration work today, step by step (Google Form → coordinator → confirmation → payment)?
11. Which registrations need manual approval? All of them, or only newcomers?
12. Which payment methods do we want (Bancontact, Payconiq, card, bank transfer)? Does the asbl's bank account allow a payment provider like Mollie?
13. How do we handle dāna / free contributions and reduced prices?
14. Cancellation and refund policy?

## Agenda and communication
15. Thu Huong's Google Calendar: what will it contain, and can it be linked to the website agenda (or should the website become the source)?
    - Proposal: the website becomes the source, see D8 in [05 – Decisions](05-decisions.md). Still to check with Thu Huong: what is in her Google Calendar today, and is it still needed alongside the website's feed?
16. Can we see the existing Mailchimp mailings?
17. Is there a Facebook page/group or other social media accounts? Who manages them?
18. Which internal information per event should be visible only to volunteers?

## Content
19. Are there good photos of the centre and its surroundings (and permission to use them)?
20. Who could make an explanatory video, or a volunteer interview?

## Way of working
21. How do the technical team members collect input (ideas, remarks, corrections) from non-technical people, so that it reaches the document maintainer as a GitHub Issue? (see D7 in [05 – Decisions](05-decisions.md))

## Current website – from the plugin list (2026-11-28)
See the plugin list in [01 – Current situation](01-current-situation.md).

22. Which **PHP version** does the server run now, and can the hosting provider upgrade it? Who can request that? **Very urgent.**
    - **To do:** contact Matthias to ask whether it is OK to update PHP. *(2026-11-29)*
    - **Important:** just before the update, make a fresh backup (files and database) and download it.
23. Where do the content types **Bibliotheque** and **Audiotheque** come from (theme, custom code in `functions.php`, or a *must-use plugin*)? How many items do they contain? *(Partly answered, 2026-11-28: there are no must-use plugins, so the theme or custom code. Still to check which of the two, and how many items.)*
24. What are the three **PublishPress** plugins used for? Which user roles exist, and which pages are restricted?
25. Does **UpdraftPlus** really make regular backups? How often, and where are they stored (only on the server, or also remotely)? *(Answered, 2026-11-28: files and database once a month, only on the web server; no remote storage is configured. Still to decide: which remote storage we connect (e.g. Google Drive or Dropbox of the asbl), who gets access to that account, and how often a backup is made.)*
26. Is **Ray Enterprise Translation** (automatic translation) paid, and is it still used?
27. Why is **Query Monitor** (developer tool) switched on, and may it be deactivated? Why is **Yoast SEO** switched off?
28. What is the **drop-in** mentioned in the plugin list (usually a caching file)?
