# 01 – Huidige situatie

> Analyse van https://dhammagroupbrussels.be/ op 2026-11-20. Voeg bevindingen hieronder toe, met bron en datum.

## Technologie
- **CMS:** WordPress, versie **6.8.13** (beheerpaneel, 2026-11-22).
- **Onderhoud:** er staan **11 updates** open in het beheerpaneel (2026-11-22). De site wordt dus waarschijnlijk niet regelmatig bijgewerkt. Welke updates het zijn: nog te bekijken.
- **Thema:** het "Rara"-thema (vermeld in de footer). Gedateerde look, slechte ervaring op mobiel.
- **Talen:** Frans, Nederlands, Engels, Duits (taalkeuzemenu). Beheerd met de gratis versie van **Polylang** (bevestigd in het beheerpaneel, 2026-11-28; zie "Geïnstalleerde plugins" hieronder). De Nederlandse site heeft een andere menustructuur en andere URL's dan de Franse.
- **Jetpack:** bevestigd in het beheerpaneel (2026-11-22). Levert o.a. het CDN voor afbeeldingen en de bezoekersstatistieken ("Stats"). Die statistieken kunnen tonen welke pagina's het meest bezocht worden.
- **Eigen inhoudstypes:** het beheerpaneel heeft de menu-items **Bibliotheque** en **Audiotheque** (2026-11-22). Dat zijn waarschijnlijk *custom post types* (eigen soorten inhoud, toegevoegd door een plugin of het thema). Nog uit te zoeken: welke plugin ze aanmaakt en hoeveel items erin zitten. Die inhoud moet later meeverhuizen naar de nieuwe site.
- **Cookieplugin:** Cookie Compliance (Hu-manity.co, vroeger "Cookie Notice"). De Nederlandse banner toont een kapotte placeholder `[cookies_policy_link]`.
- **Reacties** staan aan op de homepage (waarschijnlijk niet nodig).
- **Hosting:** eigen hostingpakket bij **Hetzner** (Duits hostingbedrijf), geen WordPress.com. Bron: *Tools → Site Health → Info* in het beheerpaneel. Het mappenpad van WordPress (`/usr/www/users/…`) is typisch voor Hetzner-webhosting, en een online hostingchecker bevestigde Hetzner (2026-11-29).
  - **Server:** Linux (x86_64), webserver **Apache** (2026-11-29).
  - **Beheerpaneel van de hosting:** **konsoleH** (`konsoleh.hetzner.com`). Lowie heeft de login (2026-11-29). Nog te bekijken: pakket, looptijd en prijs, subdomeinen, databases, back-ups van Hetzner, PHP-versie, schijfruimte.
  - **Domeinnaam:** nog na te gaan of die ook bij Hetzner geregistreerd is (opzoeken via whois.dnsbelgium.be).
  - Zie ook open vraag 5 in [06 – Open vragen](06-open-questions.md).

### Geïnstalleerde plugins
Bron: pluginlijst in het beheerpaneel, 2026-11-28. In totaal **18 plugins**: 15 actief, 3 inactief. Er is ook 1 *drop-in* (een speciaal PHP-bestand in de map `wp-content`, meestal voor caching; niet zichtbaar in de lijst). 16 plugins hebben automatische updates aan, 2 niet.

| Plugin | Versie | Status | Waarvoor | Opmerking |
|---|---|---|---|---|
| Advanced Editor Tools | 5.10.1 | actief | Extra knoppen in de editor (Gutenberg en klassiek) | |
| Akismet Anti-spam | 5.7.2 | **inactief** | Spamfilter voor reacties en formulieren | Niet ingesteld (geen API-sleutel) |
| BBQ Firewall | 20261106 | actief | Eenvoudige firewall tegen kwaadaardige aanvragen | |
| Classic Editor | 1.7.0 | actief | Zet de oude WordPress-editor terug | Wijst op een oude manier van werken |
| Contact Form 7 | 6.1.7 | actief | Contactformulieren | |
| Cookie Compliance (Hu-manity.co) | 3.1.21 | actief | Cookiebanner en toestemming (GDPR) | Zie kapotte placeholder hierboven |
| Easy Updates Manager | 9.0.24 | **inactief** | Updates beheren | |
| Ivory Search | 5.5.20 | actief | Uitgebreide zoekfunctie | |
| Jetpack | 15.8.1 | actief | Statistieken, CDN voor afbeeldingen, beveiliging | |
| Polylang | 3.9.2 | actief | Meertaligheid (FR/NL/EN/DE) | Gratis versie |
| PublishPress Authors Free | 4.18.0 | actief | Meerdere auteurs per bericht | Update naar 4.20.1 geblokkeerd: **PHP-versie te oud** |
| PublishPress Capabilities Free | 2.53.0 | actief | Gebruikersrollen en rechten beheren | Update naar 2.54.0 geblokkeerd: **PHP-versie te oud** |
| PublishPress Permissions Free | 4.9.1 | actief | Toegang tot pagina's/berichten per rol beperken | Update naar 5.0.3 geblokkeerd: **PHP-versie te oud** |
| Query Monitor | 3.18.0 | actief | Ontwikkelaarstool (fouten, trage queries) | Update naar 4.1.2 beschikbaar; auto-updates uit. Hoort normaal niet actief op een live site |
| Ray Enterprise Translation | 1.7.5 | actief | Automatische vertaling via de cloud | Waarschijnlijk gekoppeld aan Polylang. Nog na te gaan: betalend? |
| Recent Posts Widget With Thumbnails | 7.2.0 | actief | Lijst met recente berichten in de zijbalk | |
| UpdraftPlus – Backup/Restore | 1.26.16 | actief | Back-ups | Bestanden én database: **één keer per maand** (2026-11-28). Standaarduitsluitingen (cache, tijdelijke mappen, oude back-ups). **Geen externe opslag**: de back-ups staan alleen op de webserver zelf (2026-11-28). |
| Yoast SEO | 25.4 | **inactief** | Zoekmachineoptimalisatie | Auto-updates uit |

**Wat valt op:**
- De **PHP-versie** van de server is te oud voor de nieuwste versies van de drie PublishPress-plugins. PHP is de programmeertaal waarin WordPress draait; een oude versie is een veiligheidsrisico en moet bij de hosting opgetrokken worden. **Dit is dringend.**

> **Belangrijk – PHP-update:** de update van PHP is **heel dringend** (veiligheid). Er worden al back-ups gemaakt, maar maak **net vóór de PHP-update eerst een verse back-up** (bestanden én database) in UpdraftPlus, en download die naar een eigen computer (de back-ups staan nu alleen op de webserver). Zo kunnen we terug als een plugin of het thema niet werkt met de nieuwe PHP-versie. *(2026-11-29)*
>
> **To do:** contact opnemen met Matthias om te vragen of het ok is om PHP te updaten. *(2026-11-29)*
- **Bibliotheque** en **Audiotheque** komen uit geen enkele plugin in deze lijst. Er zijn ook geen *must-use plugins* (plugins die niet in de gewone lijst verschijnen; bevestigd in de UpdraftPlus-instellingen, 2026-11-28). Ze worden dus bijna zeker aangemaakt door het thema (Rara) of door eigen code (bv. in `functions.php`). Nog uit te zoeken.
- **Back-ups** (UpdraftPlus) worden maar **één keer per maand** gemaakt, voor de bestanden én voor de database. Bij een probleem kan tot een maand aan wijzigingen verloren gaan. Bovendien is er **geen externe opslag** ingesteld: de back-ups staan alleen op de webserver. Valt de server uit of wordt de site gehackt, dan zijn de site én de back-ups weg.
- De drie PublishPress-plugins wijzen erop dat er ooit verschillende gebruikersrollen en afgeschermde inhoud ingesteld zijn. Nog na te gaan welke pagina's afgeschermd zijn (relevant voor de interne informatie voor vrijwilligers).
- Er is **geen SEO-plugin actief** (Yoast staat uit).

## Structuur van de site (Frans menu)
- Actualités (Nieuws)
- À propos: geschiedenis, centrum Dhammaramsi, leraren, lekenbegeleiders, Vipassana, Mahasi-/Abhidhamma-/Metta-retraites, foto's
- Agenda
- Retraites: intensieve retraites, intensieve weekends, intensieve dagen, jongerenretraites, individuele verblijven, meditatieve verblijven
- Activiteiten: wekelijkse avonden, online avonden, veyyavacca-dagen, kinderdag
- Bronnen: bibliotheek, publicaties, audio-onderricht
- Contact
- Footer: giften / vrijwilligerswerk, privacybeleid

Het menu is groot en diep. De volledige navigatie staat twee keer in de opmaak van de pagina.

## Locaties
- **Brussel – Montgomery** (rue de la Duchesse 2)
- **Centrum Dhammaramsi – Rivière** (Route de Floreffe 22), het belangrijkste retraitecentrum
- **Bosvoorde** (avenue Franklin Roosevelt 264)

## Agendapagina
- Eén lange, met de hand getypte tekstpagina (~16.000 tekens), met maandtitels en één regel per evenement. Geen agenda-plugin.
- Typisch item: `DD/MM – DD/MM: [evenement] begeleid door [leraar] … – INSCHRIJVING`.
- Locatie en prijs **ontbreken** meestal in de agenda.
- Sommige items staan op "nog te bevestigen".
- Links verwijzen naar pagina's van oude jaren (bv. `abhidhammaretraite2020`, `herfstretraite-2025`).
- Bovenaan staat losse tekst "2.12.0.0".
- Geen ankers of maandnavigatie. Moeilijk leesbaar op een smartphone.

## Inschrijven en betalen
- Bijna elk evenement linkt naar een apart **Google Form**. Sommige links ontbreken.
- **Geen online betaling.** Betalen gebeurt via overschrijving.
- Prijzen staan verspreid over verschillende retraitepagina's, bijvoorbeeld:
  - intensieve retraites: €27/dag (slaapzaal), €40/dag (eenpersoonskamer);
  - weekend: €50 (slaapzaal), €80 (eenpersoonskamer);
  - dagretraite: minimaal €20;
  - het onderricht is gratis; een gift (dāna) aan de leraar is gebruikelijk.
- Giften: doorlopende opdracht naar de rekening van Dhamma Group vzw (op de giftenpagina).

## Retraitepagina's
- Op de retraitepagina's (bv. https://dhammagroupbrussels.be/en/abhidhammaretreat/) staat informatie die eigenlijk alleen bedoeld of nuttig is voor de interne medewerkers van het centrum (vrijwilligers), en niet voor bezoekers die aan de retraite willen deelnemen.
- Die interne informatie staat gemengd tussen de informatie voor deelnemers. Dat maakt de pagina langer en verwarrender voor bezoekers.
- **Gewenst:** de informatie splitsen. De interne informatie moet alleen zichtbaar zijn voor vrijwilligers, in een duidelijk apart vak.

## Belangrijkste problemen (samenvatting)
1. Verouderde look, niet geschikt voor mobiel.
2. Te complex: groot menu, te veel stappen tot de inschrijfknop.
3. De agenda is onleesbare tekst zonder structuur (geen locatie, prijs of filters).
4. Inschrijvingen verspreid over Google Forms; geen online betaling; geen overzicht van vrije plaatsen.
5. Inhoud vertalen naar 3–4 talen is veel handwerk.
6. Kleine fouten: kapotte cookietekst, losse tekst, verouderde links.
7. Zwakke positie in Google (8e voor "vipassana" in Vlaanderen – zie [03 – Ideeën](03-ideas.md)).
8. Retraitepagina's mengen interne informatie voor vrijwilligers met informatie voor deelnemers.
