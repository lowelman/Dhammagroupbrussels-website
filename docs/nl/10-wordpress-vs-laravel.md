# 10 – WordPress of Laravel?

> Status: **ter bespreking** (LH, 2026-12-04). Vergelijking om te beslissen op welk platform de nieuwe website gebouwd wordt, vóór we aan de bouw beginnen.
>
> Uitgangspunt: **als alles wat we willen met WordPress kan, gaat de voorkeur naar WordPress** (zie ook D5 in [05 – Beslissingen](05-decisions.md)). Daarom staan in deze vergelijking ook de **beperkingen van WordPress op lange termijn**: waar het later kan knellen, en wat we dan kunnen doen.

## 1. Wat zijn het?
| | WordPress | Laravel |
|---|---|---|
| **Soort** | Een **CMS** (*content management system*): een kant-en-klaar systeem om een website te beheren, met een beheerpaneel, een editor, gebruikers en duizenden *plugins* (uitbreidingen). | Een **framework**: een gereedschapskist voor programmeurs om zelf een webapplicatie te bouwen. Er is geen kant-en-klare website, editor of beheerpaneel. |
| **Taal** | PHP | PHP |
| **Wie bouwt?** | Vooral **instellen en plugins kiezen**, met af en toe wat eigen code. | Bijna alles wordt **geprogrammeerd**. |
| **Vergelijking** | Een huis kopen en verbouwen. | Een huis laten bouwen op een leeg perceel. |

Een tussenvorm bestaat ook: een CMS dat op Laravel gebouwd is (bv. *Statamic* of *Twill*), of Laravel met een kant-en-klaar beheerpaneel (bv. *Filament*). Die verkleinen het werk, maar het blijft een maatwerkproject dat een ontwikkelaar nodig heeft.

## 2. Wat moet de nieuwe website kunnen, en hoe doe je dat?
Gebaseerd op de vereisten in [02 – Doelen en vereisten](02-goals-and-requirements.md), [04 – Technologie en architectuur](04-technology-and-architecture.md) en [09 – Inschrijvingen en bezetting](09-registration-and-occupancy.md).

Legende: ✅ kan met bestaande plugins of pakketten · 🟡 kan, maar met beperkingen, compromissen of wat eigen code · 🔧 moet (grotendeels) zelf gebouwd worden

| Behoefte | WordPress | Laravel |
|---|---|---|
| Moderne, responsive site (R1, R2) | ✅ Thema (bv. Kadence, GeneratePress) | 🔧 Zelf ontwerpen en bouwen |
| Pagina's en teksten aanpassen door vrijwilligers zonder technische kennis (R18) | ✅ Ingebouwde editor, de sterkste troef van WordPress | 🟡 Beheerpaneel (bv. Filament) of Statamic. Een editor zo eenvoudig als die van WordPress vraagt veel werk. |
| Agenda met gestructureerde evenementen, filters, ICS / "toevoegen aan agenda" (R3–R5, D8) | ✅ *The Events Calendar* of *Events Manager* | 🔧 Zelf bouwen (er zijn pakketten voor ICS) |
| Meertaligheid FR / NL / EN (/ DE) (R12) | ✅ *Polylang* (nu al in gebruik) of *WPML* | 🟡 Pakketten bestaan (bv. *spatie/laravel-translatable*), maar het vertaalbeheer voor vrijwilligers moet zelf gebouwd worden |
| Online betalen met Mollie + overschrijving (R7) | ✅ Mollie-plugins voor WooCommerce en formulierplugins | ✅ Officieel Mollie-pakket voor Laravel; de rest (betaalstatus, overschrijvingen opvolgen) zelf bouwen |
| Inschrijfformulier per evenement (R6) | ✅ Boekings- of formulierplugin | 🔧 Zelf bouwen |
| Prijsvarianten, dāna / vrije bijdrage (R8) | 🟡 Kan met de meeste boekingsplugins; de dāna-logica moet passen in wat de plugin toelaat | 🔧 Zelf bouwen, volledig naar wens |
| **Capaciteit per geslacht × kamertype, per nacht, deelverblijven, bedden toewijzen** (R9, [09](09-registration-and-occupancy.md)) | 🟡 **Het zwakke punt.** Waarschijnlijk kan geen standaardplugin dit volledig (zeker niet "per bed en per nacht", K1c). Oplossing: een eenvoudiger ontwerpkeuze (bv. K1a/K2b) of een eigen kleine plugin bovenop de boekingsplugin. | ✅ **De sterkste troef van Laravel.** Precies op maat te bouwen, met een eigen databank voor bedden, nachten en categorieën. Wel veel werk. |
| Manuele goedkeuring met één klik → automatisch betaallink (R10) | 🟡 Sommige boekingsplugins hebben een goedkeuringsstap; de exacte flow hangt af van de plugin | 🔧 Zelf bouwen, volledig naar wens |
| Nieuwkomers herkennen + aparte mail waarop men kan antwoorden ([03](03-ideas.md)) | 🟡 Een vraag in het formulier + voorwaardelijke e-mail kan met de meeste formulier- en boekingsplugins. Herkennen via vroegere inschrijvingen vraagt eigen code. | ✅ Eenvoudig te bouwen |
| Automatische herinneringsmails (retraite, betaling) ([03](03-ideas.md)) | 🟡 Kan met plugins (bv. automatiseringsplugins zoals *FluentCRM* of *AutomatorWP*) of eigen code. Let op: *WP-Cron* (de ingebouwde planner) loopt alleen als er bezoekers zijn → een echte *cron job* op de server instellen. | ✅ Ingebouwd: geplande taken (*scheduler*), wachtrijen (*queues*) en e-mailsjablonen |
| Interne informatie alleen voor vrijwilligers (R11) | ✅ Gebruikersrollen (*PublishPress* is al geïnstalleerd) | ✅ Ingebouwde authenticatie en rechten |
| Overzichten voor de coördinator (bezetting per nacht, betalingen, export) ([09](09-registration-and-occupancy.md) §5) | 🟡 Basisoverzichten in de plugin; specifieke overzichten vragen eigen code | ✅ Volledig op maat |
| Nieuwsbrief (R14) | ✅ Mailchimp-plugin | ✅ Mailchimp-pakket |
| SEO (R15) | ✅ *Yoast SEO* of *Rank Math*: alles kant-en-klaar | 🟡 Zelf regelen (titels, sitemap, gestructureerde data): kan, maar niets is automatisch |
| Bibliotheek en Dhamma-talks (R16) | ✅ Bestaande inhoud blijft in WordPress | 🔧 Alles (ongeveer 1.000 pagina's, audio, bibliotheekfiches) **migreren** naar een nieuw systeem |
| GDPR en cookiebanner (R17) | ✅ Plugins | 🟡 Zelf inbouwen |
| Veilig en onderhouden (R19) | 🟡 Veel plugins = veel updates; plugins zijn een geliefd doelwit van hackers | 🟡 Minder aanvalsoppervlak, maar elke update van Laravel en de pakketten moet een ontwikkelaar uitvoeren en testen |

**Conclusie van de tabel:** bijna alles kan met WordPress, de meeste dingen zelfs zonder te programmeren. Het enige echt moeilijke stuk is het **inschrijvingssysteem met de bezetting per nacht en per bed**. Dat is precies waar Laravel sterk is, maar het is ook maar één onderdeel van de website.

## 3. Voor- en nadelen

### WordPress
**Voordelen**
- **Vrijwilligers kunnen zelf aanpassen**: pagina's, agenda, teksten en foto's, zonder programmeur (R18). Veel mensen kennen WordPress al.
- **De huidige site draait al op WordPress**: ongeveer 1.000 pagina's, de bibliotheek, de audio en de URL's (belangrijk voor de positie in Google) blijven behouden. Geen grote migratie.
- **Snel resultaat**: de meeste onderdelen zijn plugins die je installeert en instelt.
- **Goedkoop**: draait op het huidige hostingpakket bij Hetzner. Betalende plugins kosten meestal tientallen tot enkele honderden euro per jaar.
- **Niet afhankelijk van één persoon**: er zijn veel WordPress-ontwikkelaars en -vrijwilligers; iemand anders kan het overnemen.
- **SEO, meertaligheid, cookies, back-ups**: allemaal kant-en-klaar.

**Nadelen**
- **Het inschrijvingssysteem moet passen in wat een plugin kan.** Voor de complexe bezettingsregels (zie [09](09-registration-and-occupancy.md)) zijn compromissen nodig, of eigen code.
- **Afhankelijk van plugins van andere bedrijven**: een plugin kan duurder worden, ophouden te bestaan, of na een update niet meer samenwerken met een andere plugin.
- **Onderhoud en veiligheid**: elke plugin moet up-to-date blijven. De huidige site toont wat er gebeurt als dat niet gebeurt (verouderde PHP, geblokkeerde updates).
- **Veel plugins = tragere site** en meer kans op conflicten.
- **Moeilijker te testen en in Git te beheren**: veel instellingen staan in de database, niet in bestanden (zie vraag 29 in [06 – Open vragen](06-open-questions.md)).

### Laravel
**Voordelen**
- **Volledig op maat**: het inschrijvingssysteem kan precies doen wat wij willen (per bed, per nacht, deelverblijven, goedkeuring, nieuwkomers, overzichten).
- **Sterk in automatisering**: geplande taken, wachtrijen en e-mails zijn ingebouwd.
- **Proper datamodel**: inschrijvingen, bedden en betalingen in eigen, duidelijke tabellen. Makkelijk voor rapporten en export.
- **Geen afhankelijkheid van tientallen plugins**: minder aanvalsoppervlak, minder conflicten.
- **Goed te testen en in Git te beheren**: alle code en structuur staan in bestanden; werkt goed met Docker.

**Nadelen**
- **Alles moet gebouwd worden**: ook wat WordPress gratis geeft (editor, agenda, meertaligheid, SEO, cookiebanner, mediabibliotheek). Dat is maanden werk.
- **Grote migratie**: alle bestaande inhoud (ongeveer 1.000 pagina's, bibliotheek, audio) moet overgezet worden, met risico op verlies van de positie in Google als URL's veranderen.
- **Sterk afhankelijk van één ontwikkelaar**: elke nieuwe functie of aanpassing (ook kleine) vraagt een programmeur. Als die persoon stopt, is het moeilijk om iemand te vinden die het maatwerk overneemt.
- **Vrijwilligers kunnen minder zelf**: tenzij er veel tijd in een gebruiksvriendelijk beheerpaneel gestoken wordt.
- **Zwaardere hosting**: Laravel heeft o.a. *Composer*, een *cron job* voor geplande taken en een *queue worker* (een proces dat altijd draait) nodig. Op een gewoon webhostingpakket kan dat beperkt zijn; vaak is een VPS (eigen virtuele server) of een betalende dienst (bv. *Laravel Forge* of *Laravel Cloud*) nodig → meer kosten en meer beheer.
- **Updates**: ongeveer elk jaar komt er een nieuwe hoofdversie van Laravel. Elke versie krijgt ongeveer twee jaar beveiligingsupdates; daarna moet een ontwikkelaar de site bijwerken.

## 4. Beperkingen van WordPress op lange termijn
Als we voor WordPress kiezen, moeten we deze beperkingen kennen, zodat we ze bewust opvolgen:

1. **Het inschrijvingssysteem kan WordPress ontgroeien.** Als we later meer willen dan een plugin kan (bv. automatische beddenverdeling per nacht, een persoonlijk account per deelnemer met historiek, een app, koppeling met de boekhouding), wordt het steeds meer maatwerk bovenop een plugin die daar niet voor gemaakt is.
2. **Afhankelijkheid van de gekozen boekingsplugin.** De inschrijvingsgegevens zitten in het formaat van die plugin. Overstappen naar een andere plugin of een ander systeem kan later moeilijk zijn.
3. **De datastructuur van WordPress is niet gemaakt voor boekingen.** WordPress bewaart alles als "berichten" met losse extra velden. Voor ingewikkelde overzichten (bezetting per nacht, per slaapzaal, per geslacht) wordt dat traag en omslachtig.
4. **Kosten kunnen oplopen.** Elke betalende plugin heeft een jaarlijkse licentie. Met 3–5 betalende plugins loopt dat op.
5. **Onderhoud blijft nodig.** Een WordPress-site met veel plugins is niet "klaar": iemand moet updates opvolgen, back-ups controleren en problemen na updates oplossen.
6. **Automatisering hangt af van plugins.** Complexe e-mailregels ("stuur een herinnering 7 dagen voor de retraite, alleen naar wie goedgekeurd is maar nog niet betaald heeft") kunnen botsen met wat een plugin toelaat.

**Hoe beperken we die risico's?**
- **Kies plugins met een grote gebruikersbasis** en een actief ontwikkelteam; zo weinig mogelijk plugins.
- **Zet eigen aanpassingen in één eigen plugin** (niet in het thema of verspreid over de site), en bewaar die in Git.
- **Zorg dat de inschrijvingsgegevens exporteerbaar zijn** (bv. CSV), zodat we later kunnen overstappen.
- **Hou de deur open voor een "hybride" oplossing** (zie 5).

## 5. Een tussenweg voor later: hybride
Als het inschrijvingssysteem in de toekomst te complex wordt voor WordPress, hoeft niet de hele site over te stappen:
- **WordPress blijft voor de inhoud**: pagina's, agenda, bibliotheek, audio, SEO, meertaligheid. Vrijwilligers blijven alles zelf aanpassen.
- **Alleen het inschrijvingssysteem wordt een aparte applicatie** (bv. in Laravel), op een subdomein zoals `inschrijven.dhammagroupbrussels.be`. De agenda in WordPress linkt naar het inschrijfformulier in die applicatie.

Zo krijgt elk onderdeel het platform dat er het best bij past. Dit is pas nodig als WordPress echt tekortschiet; het is geen startpunt.

## 6. Een eigen inschrijvingsplugin?
> **Voorlopige voorkeur: optie B** (zie D9 in [05 – Beslissingen](05-decisions.md), status *Voorgesteld*). Dit moet nog **verder bestudeerd en besproken** worden voor we het definitief kiezen. *(LH, 2026-12-04)*

### 6.1 Hoe moeilijk is een eigen plugin?
Een eenvoudige WordPress-plugin maken is niet moeilijk. Het inschrijvingssysteem uit [09 – Inschrijvingen en bezetting](09-registration-and-occupancy.md) is wel een flink stuk software. Moeilijkheid per onderdeel:

| Onderdeel | Moeilijkheid | Waarom |
|---|---|---|
| Inschrijfformulier met velden en controles | 🟢 Eenvoudig | Standaardwerk; wel opletten voor veiligheid (invoer controleren, bescherming tegen misbruik van het formulier) |
| Eigen tabellen in de database (inschrijvingen, bedden, nachten) | 🟡 Middel | Het datamodel goed uitdenken is het belangrijkste werk; fouten zijn later moeilijk te herstellen |
| **Capaciteit per geslacht × kamertype, per nacht, deelverblijven** | 🔴 Moeilijk | Het hart van het systeem. Veel randgevallen (bv. twee mensen die tegelijk het laatste bed boeken), grondig testen nodig |
| Beheerschermen voor de coördinator (overzicht per nacht, goedkeuren, verplaatsen, capaciteit aanpassen) | 🟡–🔴 Middel tot moeilijk | Veel schermen, en ze moeten eenvoudig genoeg zijn voor vrijwilligers |
| Betalen met Mollie | 🟡 Middel | De *webhook* (Mollie meldt de site wanneer er betaald is), mislukte of terugbetaalde betalingen, overschrijvingen |
| Nieuwkomers herkennen + aparte mail | 🟢 Eenvoudig | Vraag in het formulier en/of e-mailadres opzoeken in vroegere inschrijvingen |
| Automatische herinneringsmails | 🟡 Middel | Planning met een echte *cron job*, en een SMTP-plugin zodat de mails niet in de spam belanden (zie vraag 31 in [06 – Open vragen](06-open-questions.md)) |
| Meertaligheid (FR/NL/EN) van formulier en mails | 🟡 Middel | Alle teksten vertaalbaar maken, samenwerken met Polylang |
| GDPR / privacy | 🟡 Middel | Persoonsgegevens beveiligen, exporteren en wissen op verzoek, bewaartermijn |
| Onderhoud op lange termijn | 🟡 Doorlopend | Bij elke nieuwe versie van WordPress of PHP controleren of de plugin nog werkt |

Ruwe inschatting voor het **volledige** systeem: voor een ervaren WordPress-ontwikkelaar eerder weken tot enkele maanden dan dagen. Met AI-hulp is het haalbaar, maar iemand moet het systeem begrijpen, testen en onderhouden. Het gaat over persoonsgegevens en betalingen, dus fouten zijn niet onschuldig.

### 6.2 Drie aanpakken
| Aanpak | Wat bouwen we zelf? | Beoordeling |
|---|---|---|
| **A. Alles in een eigen plugin** | Alles uit de tabel in 6.1 | Meeste vrijheid, maar meeste werk, en sterk afhankelijk van één ontwikkelaar |
| **B. Bestaande plugin + kleine eigen uitbreiding** | Alleen wat nergens bestaat: vooral de **bezettingslogica** (capaciteit per categorie en per nacht) en het **overzicht voor de coördinator**. Formulier, betaling (Mollie) en e-mails komen van een bestaande formulier- of boekingsplugin. | **Voorlopige voorkeur** |
| **C. Alleen een bestaande plugin** | Niets; de ontwerpkeuzes uit [09](09-registration-and-occupancy.md) worden eenvoudiger (bv. capaciteit per categorie voor de hele retraite in plaats van per nacht) | Minste werk; haalt waarschijnlijk niet alles wat we willen |

### 6.3 Waarom optie B?
- We bouwen **alleen het stuk dat echt nergens bestaat**. Formulieren, betalingen en e-mails zijn opgelost problemen; die laten we over aan een plugin die door anderen onderhouden wordt.
- De eigen code blijft **klein**, dus makkelijker te begrijpen, te testen en over te dragen.
- Het past bij de aanpak "eigen aanpassingen in één eigen plugin, bewaard in Git" (zie 4).
- Als de eigen uitbreiding later toch te groot wordt, is dat een signaal om de hybride oplossing te overwegen (zie 5).

### 6.4 Nog te bestuderen en te bespreken
- **Welke bestaande plugin** is de beste basis? Kan onze eigen code er goed op "inhaken"? Dat gebeurt via *hooks*: vaste punten in een plugin waar eigen code kan meedoen, bv. "net voor een inschrijving opgeslagen wordt". Biedt de plugin genoeg hooks, en zijn ze goed gedocumenteerd?
- **Waar staan de gegevens?** Bewaart de plugin de inschrijvingen in een vorm die onze uitbreiding kan lezen en aanvullen (bv. bezetting per nacht), of hebben we een eigen tabel nodig naast die van de plugin?
- **Wat als de plugin verandert?** Een update van de bestaande plugin kan onze uitbreiding breken. Hoe vangen we dat op (eerst testen op de testsite)?
- **Wie onderhoudt de eigen uitbreiding** op lange termijn, en hoe zorgen we dat meer dan één persoon ze begrijpt (documentatie, code in Git)?
- **Welke ontwerpkeuzes** uit [09](09-registration-and-occupancy.md) (K1–K6) bepalen hoe groot de eigen uitbreiding wordt?
- **Stap voor stap invoeren?** Bv. eerst een eenvoudige versie (inschrijven, goedkeuren, mails) bij één retraite testen, naast het huidige "Tableau de Pascal", en pas daarna de bezetting per nacht toevoegen.

Werkwijze: 2–3 kandidaat-plugins op de testsite uitproberen met deze vragen in het achterhoofd (zie ook 7).

## 7. Conclusie en advies
**Advies: WordPress**, in lijn met D5.
- Alles wat we nu willen, kan met WordPress. Het grootste deel met bestaande plugins; voor het inschrijvingssysteem met de bezetting (zie [09](09-registration-and-occupancy.md)) waarschijnlijk met **compromissen in de ontwerpkeuzes** of een **kleine eigen plugin** bovenop een bestaande plugin (optie B, voorlopige voorkeur, zie 6).
- WordPress past beter bij een vrijwilligersorganisatie: vrijwilligers kunnen zelf aanpassen, de bestaande inhoud blijft, de kosten blijven laag en het project hangt niet af van één programmeur.
- Laravel is alleen duidelijk beter voor het inschrijvingssysteem zelf. Dat rechtvaardigt niet om de hele website opnieuw te bouwen.

**Voorwaarde:** we testen dit vóór we definitief beslissen. Op de testsite proberen we 2–3 boekingsplugins uit tegen de moeilijkste eisen uit [09](09-registration-and-occupancy.md) (capaciteit per categorie, deelverblijven, goedkeuring, nieuwkomers, herinneringsmails).

**Signalen om opnieuw na te denken** (dan eerst de hybride oplossing overwegen, zie 5):
- geen enkele geteste plugin haalt de minimale eisen, ook niet met een eenvoudiger ontwerpkeuze;
- de eigen code bovenop de boekingsplugin wordt groter dan de plugin zelf;
- de coördinatoren moeten nog steeds veel manueel overzetten (zoals vandaag naar het "Tableau de Pascal").

## 8. Nog te beslissen
- Akkoord met het advies (WordPress, met de hybride oplossing als uitwijkmogelijkheid)? → bij akkoord D5 van "Voorgesteld" naar "Aanvaard" in [05 – Beslissingen](05-decisions.md).
- Welke 2–3 boekingsplugins testen we? (zie [04 – Technologie en architectuur](04-technology-and-architecture.md))
- Welke ontwerpkeuzes (K1–K6 in [09](09-registration-and-occupancy.md)) zijn we bereid eenvoudiger te maken als een plugin het anders niet kan?
