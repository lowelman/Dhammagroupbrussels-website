# 04 – Technologie en architectuur

> Status: **verkenning**. Niets is beslist, tenzij het in [05 – Beslissingen](05-decisions.md) staat.

## Kunnen we bij WordPress blijven?
**Ja – aanbevolen.** WordPress kan alles wat we nodig hebben. De huidige problemen komen van het oude thema en van de manier waarop de inhoud georganiseerd is (handgetypte agenda, Google Forms), niet van WordPress zelf.

Waarom WordPress past:
- Niet-technische vrijwilligers kunnen zelf pagina's en evenementen aanpassen (vereiste R18).
- Bestaande inhoud, URL's en de positie in Google kunnen behouden en verbeterd worden.
- Grote keuze aan plugins (uitbreidingen) voor agenda's, boekingen, betalingen en vertalingen.
- Goedkope hosting; veel mensen kennen het.

Overwogen alternatieven (voorlopig afgeraden):
- **Maatwerksite** (bv. een modern JavaScript-framework): maximale vrijheid, maar voor elke wijziging is een ontwikkelaar nodig → te afhankelijk van één persoon.
- **Statische site + extern boekingsplatform** (bv. Eventbrite): snel en goedkoop, maar vrijwilligers kunnen niet makkelijk zelf aanpassen, en externe platformen rekenen kosten aan en beperken het goedkeuringsproces.
- **Laravel** (PHP-framework): uitgebreide vergelijking met WordPress, inclusief de beperkingen van WordPress op lange termijn, in [10 – WordPress of Laravel?](10-wordpress-vs-laravel.md). *(2026-12-04)*

## Bouwstenen (voorstel)
| Behoefte | Optie(s) | Opmerkingen |
|---|---|---|
| Moderne, responsive look | Een licht blokthema: Kadence, GeneratePress, Astra of Twenty Twenty-Five | Vervangt het Rara-thema. Gebruikt de blokeditor van WordPress. |
| Duidelijke structuur en navigatie | Een eenvoudiger menu (max. 6 hoofditems, 2 niveaus), ingedeeld naar wat de bezoeker wil doen | R2. Voorstel in [11 – Structuur van de nieuwe website](11-site-structure.md) *(2026-12-09)* |
| Agenda | *The Events Calendar* of *Events Manager* | Gestructureerde evenementen (datum, locatie, leraar, taal, prijs), lijst- en maandweergave, filters, ICS-export / "toevoegen aan agenda" (R3–R5) |
| Inschrijven + betalen | 1) *Events Manager Pro* (boekingen ingebouwd in de agenda) · 2) *WooCommerce* + boekingsuitbreiding · 3) formulierplugin (*Fluent Forms* / *Gravity Forms*) | Te vergelijken op: prijsvarianten, capaciteit per categorie, goedkeuringsflow, wachtlijst |
| Betaalprovider | **Mollie** (Belgisch: Bancontact, Payconiq, kaarten, overschrijving) – eventueel Stripe | Mollie heeft plugins voor WooCommerce, Gravity Forms, Fluent Forms, … |
| Meertaligheid | *Polylang* (nu al geïnstalleerd, gratis versie) of *WPML* | Plus vertaalhulp met AI / DeepL. Nu is ook *Ray Enterprise Translation* (automatische vertaling via de cloud) geïnstalleerd: na te gaan hoe goed die werkt en wat die kost. |
| Interne info voor vrijwilligers | WordPress-gebruikersaccounts met een rol "vrijwilliger" + velden die alleen ingelogde gebruikers zien | R11. Op de huidige site zijn *PublishPress Capabilities* (rollen en rechten) en *PublishPress Permissions* (toegang per pagina) al actief; die kunnen hiervoor bruikbaar zijn. Eerst nagaan wat er nu mee ingesteld is. |
| Nieuwsbrief | Mailchimp behouden, inschrijfformulier toevoegen | R14 |
| SEO | *Yoast SEO* of *Rank Math* | R15. Yoast SEO is al geïnstalleerd op de huidige site, maar staat uit. |
| Audio / Dhamma-talks | Mediabibliotheek + audiospelerblok of een podcastplugin | R16. De bestaande inhoud van **Bibliotheque** en **Audiotheque** moet meeverhuizen; eerst uitzoeken waar die inhoudstypes vandaan komen (thema, eigen code of *must-use plugin*), want bij een nieuw thema kunnen ze anders "verdwijnen". |
| Back-ups | *UpdraftPlus* (nu al actief) | R19. Automatisch schema, kopie buiten de server (bv. Google Drive). |
| Beveiliging en onderhoud | Recente PHP-versie, automatische updates, een firewall (nu *BBQ Firewall*) | R19. De huidige PHP-versie is te oud voor sommige plugin-updates. |

## Belangrijke vereisten voor inschrijvingen (uit [03 – Ideeën](03-ideas.md))
- **Manuele goedkeuring** van inschrijvingen door de inschrijvingscoördinator, zo automatisch mogelijk gemaakt (bv. één klik op "goedkeuren" → de deelnemer krijgt automatisch een betaallink + praktische info). Optie: automatische goedkeuring voor wie al een retraite deed.
- **Capaciteit per categorie**: bv. geslacht × kamertype (eenpersoonskamer / slaapzaal) × duur (weekend, 8 dagen, …). Vandaag wordt dit beheerd in het "Tableau de Pascal" → te bestuderen.
- **Prijsvarianten** en het dāna-model / de vrije bijdrage voor het onderricht.
- **Overschrijving** als alternatief voor online betalen.
- Herinnering / opvolging van het aantal inschrijvingen (bv. 10 = weinig, 15 = ok, 20 = goed).
- **Nieuwkomers herkennen** bij de inschrijving en hen een aparte e-mail met meer uitleg sturen, waarop ze kunnen antwoorden (geen no-reply). *(zie [03 – Ideeën](03-ideas.md), 2026-12-04)*
- **Automatische e-mails** op basis van de inschrijvingsgegevens: herinnering voor de retraite, betalingsherinnering voor wie nog niet betaald heeft, enz. Hiervoor is ook een *SMTP-plugin* nodig, zodat de mails niet in de spam belanden (zie open vraag 31 in [06 – Open vragen](06-open-questions.md)). *(2026-12-04)*

Deze vereisten zijn het meest complexe deel van het project. De keuze van de inschrijvingsplugin hangt ervan af. Daarom testen we 2–3 opties op een testsite voor we beslissen.

Voorlopige voorkeur: een bestaande plugin + een kleine eigen uitbreiding voor wat nergens bestaat (vooral de bezettingslogica). Nog verder te bestuderen en te bespreken: zie D9 in [05 – Beslissingen](05-decisions.md) en hoofdstuk 6 in [10 – WordPress of Laravel?](10-wordpress-vs-laravel.md). *(2026-12-04)*

## Omgevingen
- **Lokale ontwikkeling** op de computer van de ontwikkelaar (met Docker, zie hieronder).
- **Staging / testsite**: een kopie van de site om wijzigingen te testen voor ze live gaan. Veel hostingproviders bieden dit aan.
- **Productie**: de live site.

## Bouwen terwijl de huidige site blijft draaien
**Kan de nieuwe site met hetzelfde bestaande account gebouwd worden, terwijl de huidige site online blijft tot de nieuwe klaar is?**

**Ja.** Dat is zelfs de gebruikelijke werkwijze. Belangrijk: we bouwen **niet in dezelfde WordPress-installatie** als de live site, maar in een **aparte kopie** binnen hetzelfde hosting- of WordPress-account. De bezoekers zien al die tijd gewoon de huidige site.

Mogelijke manieren (welke kan, hangt af van het soort hosting → zie open vraag 5 in [06 – Open vragen](06-open-questions.md)):

> **Huidige hosting (2026-11-29):** eigen hostingpakket bij **Hetzner** (beheer via konsoleH). Hetzner-webhosting heeft waarschijnlijk **geen stagingfunctie met één klik**, dus manier 2 (subdomein) is dan de meest voor de hand liggende keuze, eventueel gecombineerd met manier 3. Nog na te kijken in konsoleH.

| Manier | Hoe | Opmerkingen |
|---|---|---|
| **1. Stagingsite van de hostingprovider** (voorkeur) | Veel hostingproviders (en WordPress.com vanaf het Business-abonnement) maken met één klik een kopie van de site op een apart testadres. Daar bouwen we de nieuwe site. Bij de lancering wordt de staging met één klik naar de live site "gepusht". | Eenvoudigst; database en bestanden worden in één keer overgezet. |
| **2. Tweede WordPress-installatie op een subdomein** | Bv. `nieuw.dhammagroupbrussels.be` op hetzelfde hostingpakket. Bij de lancering wordt de nieuwe site naar het hoofddomein verhuisd (met een migratieplugin, bv. *Duplicator*, *All-in-One WP Migration* of *WP Migrate*). | Kan bij bijna elk hostingpakket. Bij het verhuizen moeten de adressen (URL's) in de database aangepast worden; de migratieplugins doen dat automatisch. |
| **3. Lokaal bouwen (Docker), daarna overzetten** | Eerst bouwen op de eigen computer, dan met een migratieplugin naar de staging of het subdomein brengen om samen te testen. | Combineert goed met 1 of 2 (zie fase 4 in [07 – Werkwijze](07-way-of-working.md)). |

Afgeraden: de nieuwe site bouwen **in de live installatie zelf** (nieuw thema, nieuwe plugins, nieuwe pagina's naast de oude). Dan zien bezoekers halve wijzigingen, kunnen plugins de huidige site breken, en raken oude en nieuwe inhoud door elkaar.

Aandachtspunten:
- **Testsite afschermen**: met een wachtwoord en "niet indexeren door zoekmachines", zodat Google de testsite niet als dubbele inhoud oppikt en bezoekers er niet per ongeluk op belanden.
- **Inhoud die intussen op de oude site verandert** (bv. nieuwe agenda-items) moet ook op de nieuwe site komen. Afspraak nodig: kort voor de lancering een **inhoudsstop** op de oude site, of de laatste wijzigingen manueel overnemen.
- **Betalingen testen** in de *testmodus* van de betaalprovider (bv. Mollie), zodat er geen echte betalingen gebeuren.
- **Back-up** van de huidige site vlak voor de lancering, zodat we kunnen terugkeren als er iets misloopt.
- **Oude URL's doorverwijzen** (redirects) naar de nieuwe pagina's bij de lancering, om de positie in Google te behouden.
- Plugins of thema's met een betalende **licentie** zijn soms gebonden aan één domein; nakijken of de licentie ook op de staging/het subdomein werkt.
- **PHP-versie**: de huidige server draait een te oude PHP-versie. De nieuwe site (nieuw thema, recente plugins) heeft een recente versie nodig. Dit eerst bij de hosting regelen. **Heel dringend**, ook voor de veiligheid van de huidige site; net vóór de update een verse back-up maken (zie [01 – Huidige situatie](01-current-situation.md)).
- **Overbodige plugins niet meenemen**: de nieuwe site start met een schone lijst. Van de huidige 18 plugins nemen we alleen mee wat nog nodig is (bv. Classic Editor, Advanced Editor Tools en Query Monitor zijn met een blokthema waarschijnlijk niet meer nodig).

## Docker voor lokale ontwikkeling
Voor lokale WordPress-ontwikkeling zijn **twee containers** de beste keuze:
1. **WordPress** (PHP + webserver)
2. **Database** (MariaDB of MySQL)

Waarom twee: de database en de applicatie zijn aparte onderdelen. Je kunt de WordPress-container bijwerken of vervangen zonder gegevens te verliezen, en zo zijn de officiële images bedoeld. Een tool als *docker compose* start ze samen op.

Lowie zet dit zelf op, stap voor stap, wanneer we beginnen te bouwen.

## Open technische vragen
Zie [06 – Open vragen](06-open-questions.md): hosting, beheerderstoegang, de PHP-versie, de herkomst van Bibliotheque en Audiotheque, de rollen en afgeschermde pagina's van PublishPress, de back-ups, het "Tableau de Pascal", de Google Calendar van Thu Huong.
