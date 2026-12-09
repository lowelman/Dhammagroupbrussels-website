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
| PublishPress Authors Free | 4.18.0 | actief | Meerdere auteurs per bericht | Update naar 4.20.1 was geblokkeerd (PHP te oud); **bijgewerkt na de PHP-update** (2026-12-09) |
| PublishPress Capabilities Free | 2.53.0 | actief | Gebruikersrollen en rechten beheren | Update naar 2.54.0 was geblokkeerd (PHP te oud); **bijgewerkt na de PHP-update** (2026-12-09) |
| PublishPress Permissions Free | 4.9.1 | actief | Toegang tot pagina's/berichten per rol beperken | Update naar 5.0.3 was geblokkeerd (PHP te oud); **bijgewerkt na de PHP-update** (2026-12-09) |
| Query Monitor | 3.18.0 | actief | Ontwikkelaarstool (fouten, trage queries) | Update naar 4.1.2 beschikbaar; auto-updates uit. Hoort normaal niet actief op een live site |
| Ray Enterprise Translation | 1.7.5 | actief | Automatische vertaling via de cloud | Waarschijnlijk gekoppeld aan Polylang. Nog na te gaan: betalend? |
| Recent Posts Widget With Thumbnails | 7.2.0 | actief | Lijst met recente berichten in de zijbalk | |
| UpdraftPlus – Backup/Restore | 1.26.16 | actief | Back-ups | Bestanden én database: **één keer per maand** (2026-11-28). Standaarduitsluitingen (cache, tijdelijke mappen, oude back-ups). **Geen externe opslag**: de back-ups staan alleen op de webserver zelf (2026-11-28). |
| Yoast SEO | 25.4 | **inactief** | Zoekmachineoptimalisatie | Auto-updates uit |

**Wat valt op:**
- De **PHP-versie** van de server is te oud voor de nieuwste versies van de drie PublishPress-plugins. PHP is de programmeertaal waarin WordPress draait; een oude versie is een veiligheidsrisico en moet bij de hosting opgetrokken worden. **Dit is dringend.**

> **Belangrijk – PHP-update:** de update van PHP is **heel dringend** (veiligheid). Er worden al back-ups gemaakt, maar maak **net vóór de PHP-update eerst een verse back-up** (bestanden én database) in UpdraftPlus, en download die naar een eigen computer (de back-ups staan nu alleen op de webserver). Zo kunnen we terug als een plugin of het thema niet werkt met de nieuwe PHP-versie. *(2026-11-29)*
>
> **To do:** contact opnemen met Matthias om te vragen of het ok is om PHP te updaten. *(2026-11-29)* → **Akkoord gekregen** *(2026-12-08)*; de verse back-up is gemaakt (zie het punt over back-ups hieronder).
>
> **Uitgevoerd** *(8–9 december 2026)*: PHP omgeschakeld van **7.4.33 naar 8.3** in konsoleH (HOSTING CONFIGURATION → PHP), na akkoord van de betrokkenen per e-mail. Vooraf gecontroleerd: de `.htaccess` in `public_html` zet geen eigen PHP-versie vast. Getest: 38 belangrijke publieke pagina's en 150 willekeurige pagina's uit de sitemap (geen fouten), en in het beheerpaneel het dashboard, de editor, Bibliotheque, Audiotheque, Languages, Plugins en UpdraftPlus. Site Health toont geen kritieke melding meer. Daarna de geblokkeerde plugin-updates uitgevoerd (o.a. de drie PublishPress-plugins): gelukt.
>
> **Nog open, telkens apart:** WordPress bijwerken van 6.8.13 naar 7.2 (met eerst een nieuwe back-up); `max_execution_time` verhogen (nu 60 seconden); de back-ups structureel oplossen (zie hieronder); de traagheid van de server navragen bij Hetzner.
- **Bibliotheque** en **Audiotheque** komen uit geen enkele plugin in deze lijst. Er zijn ook geen *must-use plugins* (plugins die niet in de gewone lijst verschijnen; bevestigd in de UpdraftPlus-instellingen, 2026-11-28). Ze worden dus bijna zeker aangemaakt door het thema (Rara) of door eigen code (bv. in `functions.php`). Nog uit te zoeken.
- **Back-ups** (UpdraftPlus) worden maar **één keer per maand** gemaakt, voor de bestanden én voor de database. Bij een probleem kan tot een maand aan wijzigingen verloren gaan. Bovendien is er **geen externe opslag** ingesteld: de back-ups staan alleen op de webserver. Valt de server uit of wordt de site gehackt, dan zijn de site én de back-ups weg.
  - **De geplande back-ups mislukten al anderhalf jaar** *(vastgesteld 2026-12-08)*. Bijna alle back-ups zijn rond 00:50 's nachts gestart: dat zijn de geplande maandelijkse back-ups, en ze zijn anderhalf jaar lang telkens halverwege blijven steken, door de trage server. Elke mislukte poging liet stukken achter. Zo is ongeveer 3 GB aan onbruikbare back-upbestanden op de server ontstaan. Het betekent ook dat de site al die tijd **geen betrouwbare automatische back-up** had, alleen af en toe een die toevallig wel lukte. Dat moeten we later **structureel oplossen**.
    - Bron: na "Rescan local folder for new backup sets" in UpdraftPlus verschenen 10 onvolledige back-ups (juni 2025 – december 2026), elk met slechts een deel van de onderdelen en zonder database. UpdraftPlus gebruikte in totaal 4 GB, waarvan de twee geldige back-ups maar ongeveer 1 GB.
    - De **server is uitzonderlijk traag**: bij een handmatige back-up op 7 december duurde het inpakken van de plugins (60 MB) bijna 5 uur, en de hele back-up liep ongeveer 9,5 uur tot ze vastliep vóór de database. De database moest apart geback-upt worden (8 december). Mogelijke oorzaak: beperkte rekenkracht of schijfsnelheid van het hostingpakket ("Level 1"), nog na te gaan bij Hetzner.
    - Andere vaststellingen bij deze controle: de schijfruimte van het hostingpakket was bijna vol (8 van 10 GB); UpdraftPlus bewaart maar **1** back-up (oudere worden automatisch verwijderd); er stond **geen automatische back-up van de database** meer gepland; het log bevestigt **PHP 7.4.33**. De oude `-old`-mappen van een vroeger teruggezette back-up zijn op 2026-12-08 verwijderd.
    - **Opruiming uitgevoerd (2026-12-08):** eerst een volledige nieuwe back-up gemaakt en gedownload naar een eigen computer (bestanden 7 december, database 8 december; samen ± 1 GB), net als de vorige back-up (19 november / 8 oktober). Daarna de `-old`-mappen en de 10 onvolledige back-ups verwijderd. UpdraftPlus gebruikt nu nog ± 1 GB (was 4 GB); de schijfruimte van het hostingpakket ging van **8 naar 4 GB** (van 10 GB, volgens konsoleH).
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
