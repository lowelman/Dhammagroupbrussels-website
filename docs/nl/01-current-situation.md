# 01 – Huidige situatie

> Analyse van https://dhammagroupbrussels.be/ op 2026-11-20. Voeg bevindingen hieronder toe, met bron en datum.

## Technologie
- **CMS:** WordPress.
- **Thema:** het "Rara"-thema (vermeld in de footer). Gedateerde look, slechte ervaring op mobiel.
- **Talen:** Frans, Nederlands, Engels, Duits (taalkeuzemenu). Waarschijnlijk beheerd met een meertaligheidsplugin (WPML of Polylang – te bevestigen). De Nederlandse site heeft een andere menustructuur en andere URL's dan de Franse.
- **Andere plugins (afgeleid):** Jetpack (CDN voor afbeeldingen), een cookieplugin (de Nederlandse banner toont een kapotte placeholder `[cookies_policy_link]`).
- **Reacties** staan aan op de homepage (waarschijnlijk niet nodig).
- **Hosting / beheerderstoegang:** onbekend → zie [06 – Open vragen](06-open-questions.md).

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
