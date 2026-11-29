# 01 – Current situation

> Analysis of https://dhammagroupbrussels.be/ as of 2026-11-20. Add findings below; keep the source and date.

## Technology
- **CMS:** WordPress, version **6.8.13** (admin dashboard, 2026-11-22).
- **Maintenance:** there are **11 pending updates** in the admin dashboard (2026-11-22). So the site is probably not updated regularly. Which updates they are: still to be checked.
- **Theme:** "Rara" theme (named in the footer). Dated look, poor mobile experience.
- **Languages:** French, Dutch, English, German (language switcher). Managed with the free version of **Polylang** (confirmed in the admin dashboard, 2026-11-28; see "Installed plugins" below). The Dutch site has a different menu structure and URLs than the French one.
- **Jetpack:** confirmed in the admin dashboard (2026-11-22). Provides, among other things, the image CDN and the visitor statistics ("Stats"). These statistics can show which pages are visited most.
- **Custom content types:** the admin dashboard has the menu items **Bibliotheque** and **Audiotheque** (2026-11-22). These are probably *custom post types* (custom kinds of content, added by a plugin or the theme). Still to find out: which plugin creates them and how many items they contain. This content will have to be moved to the new site later.
- **Cookie plugin:** Cookie Compliance (Hu-manity.co, formerly "Cookie Notice"). The Dutch banner shows a broken placeholder `[cookies_policy_link]`.
- **Comments** are enabled on the home page (probably not needed).
- **Hosting:** own hosting package at **Hetzner** (German hosting company), not WordPress.com. Source: *Tools → Site Health → Info* in the admin dashboard. The WordPress folder path (`/usr/www/users/…`) is typical of Hetzner web hosting, and an online hosting checker confirmed Hetzner (2026-11-29).
  - **Server:** Linux (x86_64), web server **Apache** (2026-11-29).
  - **Hosting control panel:** **konsoleH** (`konsoleh.hetzner.com`). Lowie has the login (2026-11-29). Still to check: package, term and price, subdomains, databases, Hetzner backups, PHP version, disk space.
  - **Domain name:** still to check whether it is also registered at Hetzner (look up via whois.dnsbelgium.be).
  - See also open question 5 in [06 – Open questions](06-open-questions.md).

### Installed plugins
Source: plugin list in the admin dashboard, 2026-11-28. In total **18 plugins**: 15 active, 3 inactive. There is also 1 *drop-in* (a special PHP file in the `wp-content` folder, usually for caching; not visible in the list). 16 plugins have automatic updates enabled, 2 do not.

| Plugin | Version | Status | Purpose | Note |
|---|---|---|---|---|
| Advanced Editor Tools | 5.10.1 | active | Extra buttons in the editor (Gutenberg and classic) | |
| Akismet Anti-spam | 5.7.2 | **inactive** | Spam filter for comments and forms | Not configured (no API key) |
| BBQ Firewall | 20261106 | active | Simple firewall against malicious requests | |
| Classic Editor | 1.7.0 | active | Restores the old WordPress editor | Points to an old way of working |
| Contact Form 7 | 6.1.7 | active | Contact forms | |
| Cookie Compliance (Hu-manity.co) | 3.1.21 | active | Cookie banner and consent (GDPR) | See broken placeholder above |
| Easy Updates Manager | 9.0.24 | **inactive** | Manage updates | |
| Ivory Search | 5.5.20 | active | Extended search function | |
| Jetpack | 15.8.1 | active | Statistics, image CDN, security | |
| Polylang | 3.9.2 | active | Multilingual (FR/NL/EN/DE) | Free version |
| PublishPress Authors Free | 4.18.0 | active | Multiple authors per post | Update to 4.20.1 blocked: **PHP version too old** |
| PublishPress Capabilities Free | 2.53.0 | active | Manage user roles and permissions | Update to 2.54.0 blocked: **PHP version too old** |
| PublishPress Permissions Free | 4.9.1 | active | Restrict access to pages/posts per role | Update to 5.0.3 blocked: **PHP version too old** |
| Query Monitor | 3.18.0 | active | Developer tool (errors, slow queries) | Update to 4.1.2 available; auto-updates off. Should normally not be active on a live site |
| Ray Enterprise Translation | 1.7.5 | active | Automatic translation via the cloud | Probably linked to Polylang. Still to check: paid? |
| Recent Posts Widget With Thumbnails | 7.2.0 | active | List of recent posts in the sidebar | |
| UpdraftPlus – Backup/Restore | 1.26.16 | active | Backups | Files and database: **once a month** (2026-11-28). Default exclusions (cache, temporary folders, old backups). **No remote storage**: the backups are stored only on the web server itself (2026-11-28). |
| Yoast SEO | 25.4 | **inactive** | Search engine optimisation | Auto-updates off |

**What stands out:**
- The server's **PHP version** is too old for the latest versions of the three PublishPress plugins. PHP is the programming language WordPress runs on; an old version is a security risk and must be upgraded at the hosting provider. **This is urgent.**

> **Important – PHP update:** the PHP update is **very urgent** (security). Backups are already being made, but **just before the PHP update, first make a fresh backup** (files and database) in UpdraftPlus, and download it to your own computer (the backups are currently stored only on the web server). That way we can go back if a plugin or the theme does not work with the new PHP version. *(2026-11-29)*
>
> **To do:** contact Matthias to ask whether it is OK to update PHP. *(2026-11-29)*
- **Bibliotheque** and **Audiotheque** do not come from any plugin in this list. There are also no *must-use plugins* (plugins that do not appear in the normal list; confirmed in the UpdraftPlus settings, 2026-11-28). So they are almost certainly created by the theme (Rara) or by custom code (e.g. in `functions.php`). Still to find out.
- **Backups** (UpdraftPlus) are made only **once a month**, for both the files and the database. If something goes wrong, up to a month of changes can be lost. Moreover, **no remote storage** is configured: the backups are stored only on the web server. If the server fails or the site is hacked, both the site and the backups are gone.
- The three PublishPress plugins suggest that different user roles and restricted content were set up at some point. Still to check which pages are restricted (relevant for the internal information for volunteers).
- There is **no active SEO plugin** (Yoast is off).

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
