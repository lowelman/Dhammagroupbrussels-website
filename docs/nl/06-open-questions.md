# 06 – Open vragen

> Vragen voor het bestuur, de organisatoren en de vrijwilligers. Zet het antwoord (met naam en datum) onder de vraag, en zet belangrijke antwoorden over naar [05 – Beslissingen](05-decisions.md).

## Organisatie
1. Wie beslist over de website (bestuur, communicatiegroep, …)? Wie geeft de finale goedkeuring?
2. Wat is het budget (hosting, betalende plugins, betaalkosten, eventueel een ontwerper)?
3. Is er een deadline (bv. voor het retraiteseizoen 2027)?
4. Wie onderhoudt achteraf de inhoud (agenda, pagina's, vertalingen)?

## Huidige website
5. Waar wordt de site gehost, en wie heeft de logins (hosting, domeinnaam, WordPress-beheer)? Is het WordPress.com of een eigen hostingpakket (welke provider en welk abonnement)? Biedt het een **stagingfunctie** of kunnen we een **subdomein** met een tweede WordPress-installatie aanmaken? (nodig om de nieuwe site te bouwen terwijl de huidige blijft draaien, zie [04 – Technologie en architectuur](04-technology-and-architecture.md))
   *(Gedeeltelijk beantwoord, 2026-11-29: eigen hostingpakket bij **Hetzner**, beheerd via konsoleH; Lowie heeft de login. Zie [01 – Huidige situatie](01-current-situation.md). Nog na te gaan: welk pakket en welke looptijd/prijs, of er een subdomein met een tweede WordPress-installatie kan (Hetzner-webhosting heeft waarschijnlijk geen stagingfunctie met één klik), waar de domeinnaam geregistreerd is, en wie er nog logins heeft.)*
6. Welke meertaligheidsplugin wordt gebruikt (WPML of Polylang)? Is het een betalende licentie? *(Beantwoord, 2026-11-28: Polylang, gratis versie, zie de pluginlijst in [01 – Huidige situatie](01-current-situation.md). Nog na te gaan: of de plugin "Ray Enterprise Translation" (automatische vertaling) betalend is.)*
7. Zijn er statistieken (Google Analytics, Jetpack-statistieken) over de bezoeken? *(Gedeeltelijk beantwoord, 2026-11-22: Jetpack Stats is actief in het beheerpaneel. Nog na te kijken: of er ook Google Analytics is, en welke pagina's het meest bezocht worden.)*
8. Moet de site in 4 talen blijven (FR, NL, EN, DE), of is Duits niet meer nodig?

## Inschrijven en betalen
9. Wat is het **"Tableau de Pascal"** precies? Kunnen we het inzien? Wie gebruikt het en hoe?
10. Hoe verloopt een inschrijving vandaag, stap voor stap (Google Form → coördinator → bevestiging → betaling)?
11. Welke inschrijvingen moeten manueel goedgekeurd worden? Allemaal, of alleen die van nieuwkomers?
12. Welke betaalwijzen willen we (Bancontact, Payconiq, kaart, overschrijving)? Laat de bankrekening van de vzw een betaalprovider zoals Mollie toe?
13. Hoe gaan we om met dāna / vrije bijdragen en verminderde prijzen?
14. Wat is het annulerings- en terugbetalingsbeleid?

## Agenda en communicatie
15. De Google Calendar van Thu Huong: wat komt erin, en kan die gekoppeld worden aan de agenda van de website (of moet de website de bron worden)?
    - Voorstel: de website wordt de bron, zie D8 in [05 – Beslissingen](05-decisions.md). Nog na te gaan met Thu Huong: wat staat er vandaag in haar Google Calendar, en is die nog nodig naast de feed van de website?
16. Kunnen we de bestaande Mailchimp-mails zien?
17. Is er een Facebookpagina of -groep, of andere socialemedia-accounts? Wie beheert die?
18. Welke interne informatie per evenement mag alleen zichtbaar zijn voor vrijwilligers?

## Inhoud
19. Zijn er goede foto's van het centrum en de omgeving (en toestemming om ze te gebruiken)?
20. Wie zou een uitlegvideo of een interview met een vrijwilliger kunnen maken?

## Werkwijze
21. Hoe verzamelen de technische teamleden de input (ideeën, opmerkingen, correcties) van niet-technische mensen, zodat die als GitHub Issue bij de documentbeheerder terechtkomt? (zie D7 in [05 – Beslissingen](05-decisions.md))

## Huidige website – uit de pluginlijst (2026-11-28)
Zie de pluginlijst in [01 – Huidige situatie](01-current-situation.md).

22. Welke **PHP-versie** draait de server nu, en kan de hosting die optrekken? Wie kan dat aanvragen? **Heel dringend.**
    - **To do:** contact opnemen met Matthias om te vragen of het ok is om PHP te updaten. *(2026-11-29)*
    - **Belangrijk:** net vóór de update een verse back-up maken (bestanden én database) en downloaden.
23. Waar komen de inhoudstypes **Bibliotheque** en **Audiotheque** vandaan (thema, eigen code in `functions.php`, of een *must-use plugin*)? Hoeveel items zitten erin? *(Gedeeltelijk beantwoord, 2026-11-28: er zijn geen must-use plugins, dus het thema of eigen code. Nog na te gaan welke van de twee, en hoeveel items.)*
24. Waarvoor worden de drie **PublishPress**-plugins gebruikt? Welke gebruikersrollen bestaan er, en welke pagina's zijn afgeschermd?
25. Maakt **UpdraftPlus** echt regelmatig back-ups? Hoe vaak, en waar worden ze bewaard (alleen op de server, of ook extern)? *(Beantwoord, 2026-11-28: bestanden en database één keer per maand, alleen op de webserver; er is geen externe opslag ingesteld. Nog te beslissen: welke externe opslag we koppelen (bv. Google Drive of Dropbox van de vzw), wie toegang krijgt tot dat account, en hoe vaak er een back-up gemaakt wordt.)*
    - **Aanvulling 2026-12-08:** de geplande back-ups zijn al anderhalf jaar telkens halverwege blijven steken door de trage server; er was dus geen betrouwbare automatische back-up. Zie "Wat valt op" in [01 – Huidige situatie](01-current-situation.md). Structureel op te lossen: waarom is de server zo traag (pakket "Level 1"?), en hoe krijgen we back-ups die wél lukken en buiten de server bewaard worden?
26. Is **Ray Enterprise Translation** (automatische vertaling) betalend, en wordt het nog gebruikt?
27. Waarom staat **Query Monitor** (ontwikkelaarstool) aan, en mag het uitgeschakeld worden? Waarom staat **Yoast SEO** uit?
28. Wat is de **drop-in** die in de pluginlijst vermeld wordt (meestal een cachingbestand)?

## Nieuwe website – code en back-ups
29. Wat zetten we van de nieuwe website in **Git/GitHub**, en hoe regelen we de **back-ups**? *(2026-12-02)*
    - Gebruikelijke aanpak: alleen de **code** in Git (eigen thema of child theme, eigen plugins of codefragmenten, de lijst van gebruikte plugins en versies, de Docker-bestanden voor lokale ontwikkeling). WordPress zelf en plugins van anderen worden opnieuw geïnstalleerd en niet in Git bewaard.
    - **Nooit** in Git, ook niet in een privé-repository: de **database** (bevat persoonsgegevens van deelnemers), de **uploads** (foto's, pdf's) en `wp-config.php` (wachtwoorden en geheime sleutels). Database en uploads worden beschermd met **back-ups** (zie vraag 25).
    - Nog te beslissen: (a) de eenvoudige aanpak (alleen thema en eigen code in Git) of een geavanceerdere opzet (bv. Bedrock met Composer en automatisch uitrollen via GitHub Actions); (b) dezelfde repository als de projectdocumenten of een aparte; (c) hoe vaak en waar de back-ups bewaard worden, en wie toegang heeft.

## Nieuwe website – inschrijvingssysteem en e-mails
30. Kunnen we een **automatisch inschrijvingssysteem** (een "app") in WordPress integreren? *(LH, 2026-12-04)*
    *(Gedeeltelijk beantwoord, 2026-12-04: **ja**, op drie manieren. Zie ook [04 – Technologie en architectuur](04-technology-and-architecture.md).)*
    - **a) Een WordPress-plugin** (aanbevolen): het inschrijvingssysteem draait in de website zelf en de gegevens staan in de eigen database. Voorbeelden: *Events Manager Pro*, *WooCommerce* + een boekingsuitbreiding, of een formulierplugin zoals *Fluent Forms* of *Gravity Forms*. Betalen via Mollie kan met de meeste van deze plugins.
    - **b) Een extern boekingsplatform** dat in de site getoond wordt (bv. met een widget of *iframe*, een venster van een andere site binnen een pagina). Snel op te zetten, maar het kost per inschrijving, de gegevens staan bij een ander bedrijf, en het goedkeuringsproces is moeilijk aan te passen.
    - **c) Een eigen plugin op maat**: past precies, maar dan hangt het onderhoud af van één ontwikkelaar.
    - **Wat nog moet blijken:** geen enkele standaardplugin zal waarschijnlijk alles kunnen wat we nodig hebben (capaciteit per geslacht en kamertype, inschrijven voor een deel van een retraite, manuele goedkeuring, nieuwkomers herkennen, automatische e-mails; zie [09 – Inschrijvingen en bezetting](09-registration-and-occupancy.md)). Daarom 2–3 plugins testen op de testsite. Wat ontbreekt, kan eventueel met een kleine eigen uitbreiding bovenop de gekozen plugin.
31. Hoe zorgen we dat **automatische e-mails van de website** goed aankomen en niet in de spam belanden? *(LH, 2026-12-04)*
    - WordPress verstuurt standaard e-mails via de webserver. Die komen vaak in de spam terecht. Oplossing: een *SMTP-plugin* (bv. *WP Mail SMTP* of *FluentSMTP*) die de mails verstuurt via een echte e-maildienst (bv. de mailbox van de vzw, of een dienst zoals Brevo of Mailgun).
    - Het domein `dhammagroupbrussels.be` moet daarvoor de juiste DNS-instellingen krijgen (*SPF*, *DKIM* en *DMARC*: technische records die bewijzen dat de mails echt van ons domein komen). Na te gaan: waar het domein beheerd wordt en wie dat kan instellen (zie ook vraag 5).
    - Nog te beslissen: via welk adres en welke dienst de mails vertrokken worden, en wat de kosten zijn.
32. Is **optie B** (een bestaande plugin + een kleine eigen uitbreiding) echt de goede aanpak voor het inschrijvingssysteem? *(LH, 2026-12-04)*
    - Voorlopige voorkeur, zie D9 in [05 – Beslissingen](05-decisions.md). Verder te bestuderen en te bespreken met het team.
    - De vragen die hierbij nog beantwoord moeten worden (welke basisplugin, waar de gegevens staan, wat bij updates van de plugin, wie de uitbreiding onderhoudt, stap voor stap invoeren): zie hoofdstuk 6.4 in [10 – WordPress of Laravel?](10-wordpress-vs-laravel.md).
