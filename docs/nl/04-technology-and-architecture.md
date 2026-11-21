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

## Bouwstenen (voorstel)
| Behoefte | Optie(s) | Opmerkingen |
|---|---|---|
| Moderne, responsive look | Een licht blokthema: Kadence, GeneratePress, Astra of Twenty Twenty-Five | Vervangt het Rara-thema. Gebruikt de blokeditor van WordPress. |
| Agenda | *The Events Calendar* of *Events Manager* | Gestructureerde evenementen (datum, locatie, leraar, taal, prijs), lijst- en maandweergave, filters, ICS-export / "toevoegen aan agenda" (R3–R5) |
| Inschrijven + betalen | 1) *Events Manager Pro* (boekingen ingebouwd in de agenda) · 2) *WooCommerce* + boekingsuitbreiding · 3) formulierplugin (*Fluent Forms* / *Gravity Forms*) | Te vergelijken op: prijsvarianten, capaciteit per categorie, goedkeuringsflow, wachtlijst |
| Betaalprovider | **Mollie** (Belgisch: Bancontact, Payconiq, kaarten, overschrijving) – eventueel Stripe | Mollie heeft plugins voor WooCommerce, Gravity Forms, Fluent Forms, … |
| Meertaligheid | *Polylang* of *WPML* (wat nu geïnstalleerd is) | Plus vertaalhulp met AI / DeepL (bv. DeepL-integratie in WPML, of een aparte plugin) |
| Interne info voor vrijwilligers | WordPress-gebruikersaccounts met een rol "vrijwilliger" + velden die alleen ingelogde gebruikers zien | R11 |
| Nieuwsbrief | Mailchimp behouden, inschrijfformulier toevoegen | R14 |
| SEO | *Yoast SEO* of *Rank Math* | R15 |
| Audio / Dhamma-talks | Mediabibliotheek + audiospelerblok of een podcastplugin | R16 |

## Belangrijke vereisten voor inschrijvingen (uit [03 – Ideeën](03-ideas.md))
- **Manuele goedkeuring** van inschrijvingen door de inschrijvingscoördinator, zo automatisch mogelijk gemaakt (bv. één klik op "goedkeuren" → de deelnemer krijgt automatisch een betaallink + praktische info). Optie: automatische goedkeuring voor wie al een retraite deed.
- **Capaciteit per categorie**: bv. geslacht × kamertype (eenpersoonskamer / slaapzaal) × duur (weekend, 8 dagen, …). Vandaag wordt dit beheerd in het "Tableau de Pascal" → te bestuderen.
- **Prijsvarianten** en het dāna-model / de vrije bijdrage voor het onderricht.
- **Overschrijving** als alternatief voor online betalen.
- Herinnering / opvolging van het aantal inschrijvingen (bv. 10 = weinig, 15 = ok, 20 = goed).

Deze vereisten zijn het meest complexe deel van het project. De keuze van de inschrijvingsplugin hangt ervan af. Daarom testen we 2–3 opties op een testsite voor we beslissen.

## Omgevingen
- **Lokale ontwikkeling** op de computer van de ontwikkelaar (met Docker, zie hieronder).
- **Staging / testsite**: een kopie van de site om wijzigingen te testen voor ze live gaan. Veel hostingproviders bieden dit aan.
- **Productie**: de live site.

## Docker voor lokale ontwikkeling
Voor lokale WordPress-ontwikkeling zijn **twee containers** de beste keuze:
1. **WordPress** (PHP + webserver)
2. **Database** (MariaDB of MySQL)

Waarom twee: de database en de applicatie zijn aparte onderdelen. Je kunt de WordPress-container bijwerken of vervangen zonder gegevens te verliezen, en zo zijn de officiële images bedoeld. Een tool als *docker compose* start ze samen op.

Lowie zet dit zelf op, stap voor stap, wanneer we beginnen te bouwen.

## Open technische vragen
Zie [06 – Open vragen](06-open-questions.md): hosting, beheerderstoegang, welke meertaligheidsplugin geïnstalleerd is, het "Tableau de Pascal", de Google Calendar van Thu Huong.
