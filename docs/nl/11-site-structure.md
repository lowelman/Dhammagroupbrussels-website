# 11 – Structuur van de nieuwe website

> Status: **voorstel ter bespreking** (LH, 2026-12-09). Nog geen beslissing. Opmerkingen en alternatieven zijn welkom (zie [07 – Werkwijze](07-way-of-working.md)).

## 1. Waarom een nieuwe structuur?
Het huidige menu is groot en diep (zie "Structuur van de site" in [01 – Huidige situatie](01-current-situation.md)):
- 7 hoofditems, met onder "À propos" en "Retraites" telkens 6 tot 9 subitems;
- een aparte pagina per type retraite (Mahasi, Abhidhamma, Sutta, Metta, …);
- activiteiten verspreid over "Retraites", "Activiteiten" en een met de hand getypte agenda.

Bezoekers vinden daardoor moeilijk de pagina die ze zoeken. Dat botst met vereiste **R2** (maximaal enkele klikken tot de inschrijfknop) en **R18** (eenvoudig te onderhouden) in [02 – Doelen en vereisten](02-goals-and-requirements.md).

## 2. Uitgangspunten
1. **Ingedeeld naar wat de bezoeker wil doen**, niet naar hoe de vereniging intern georganiseerd is.
2. **Maximaal 6 hoofditems** in het menu en **maximaal 2 niveaus** diep.
3. **Activiteiten volgens formaat**: avond, dag, weekend, retraite. Zo zien bezoekers meteen dat vipassana niet alleen in een lange retraite kan (idee A-7 in [03 – Ideeën](03-ideas.md)). Het **type** retraite (Mahasi, Abhidhamma, Sutta, Metta, zelfretraite) wordt een **categorie of filter**, geen apart menu-item.
4. **Eén bron per activiteit**: elk evenement wordt één keer ingevoerd in de agenda-plugin en verschijnt automatisch op de agenda, op de juiste aanbodpagina en op de homepage (D8 in [05 – Beslissingen](05-decisions.md)).
5. **Een duidelijke ingang voor nieuwkomers**: "Eerste keer?" (doelgroep "nieuwkomers" in 02; ideeën A-9 en A-14e in 03).
6. **Elke pagina heeft één vaste plaats**, en de structuur is **in alle talen dezelfde**.
7. **Interne informatie voor vrijwilligers zit achter een login** (R11), niet in het publieke menu.

## 3. De structuur in één tekening
```mermaid
flowchart TD
    HOME["Home"]
    HOME --> AG["Agenda"]
    HOME --> MED["Mediteren met ons"]
    HOME --> EK["Eerste keer?"]
    HOME --> DR["Dhammaramsi"]
    HOME --> BR["Dhamma-bronnen"]
    HOME --> OV["Over ons"]

    MED --> M1["Wekelijkse sessies"]
    MED --> M2["Meditatiedagen"]
    MED --> M3["Weekends"]
    MED --> M4["Intensieve retraites"]
    MED --> M5["Persoonlijk verblijf"]
    MED --> M6["Jongeren en kinderen"]

    EK --> E1["Wat is Vipassana?"]
    EK --> E2["Hoe verloopt een retraite?"]
    EK --> E3["Praktisch"]
    EK --> E4["Prijzen en dāna"]
    EK --> E5["Hoe inschrijven?"]
    EK --> E6["Veelgestelde vragen"]

    DR --> D1["Het centrum"]
    DR --> D2["Accommodatie"]
    DR --> D3["Hoe er geraken"]
    DR --> D4["Foto's"]

    BR --> B1["Lezingen en audio"]
    BR --> B2["Bibliotheek"]
    BR --> B3["Publicaties"]

    OV --> O1["Traditie en geschiedenis"]
    OV --> O2["Leraren"]
    OV --> O3["Lekenbegeleiders"]
    OV --> O4["Nieuws"]
    OV --> O5["Contact"]

    AG -.-> EV["Pagina per evenement met inschrijfknop"]
    M1 -.-> EV
    M2 -.-> EV
    M3 -.-> EV
    M4 -.-> EV
```

Dezelfde structuur in tekst:
```
Home
├─ Agenda                 (lijst + maand, filters type/taal/locatie, "abonneren")
├─ Mediteren met ons      (het aanbod, per formaat)
│   ├─ Wekelijkse sessies (Brussel, Bosvoorde, Luik?, online)
│   ├─ Meditatiedagen     (incl. veyyavacca-dagen)
│   ├─ Weekends           (intensief, studie en meditatie)
│   ├─ Intensieve retraites (filter: Mahasi, Abhidhamma, Sutta, Metta, zelfretraite)
│   ├─ Persoonlijk verblijf (individuele en meditatieve verblijven)
│   └─ Jongeren en kinderen
├─ Eerste keer?           (Wat is Vipassana · Hoe verloopt een retraite · Praktisch ·
│                          Prijzen en dāna · Hoe inschrijven · Veelgestelde vragen)
├─ Dhammaramsi            (Het centrum · Accommodatie · Hoe er geraken · Foto's)
├─ Dhamma-bronnen         (Lezingen en audio · Bibliotheek · Publicaties)
└─ Over ons               (Traditie en geschiedenis · Leraren · Lekenbegeleiders ·
                           Nieuws · Contact)

Bovenbalk (altijd zichtbaar): taalkeuze · zoeken · knop "Steun ons"
Footer: contact en adressen · nieuwsbrief · Steun ons · privacy en cookies · login vrijwilligers
Automatisch gemaakt: één pagina per evenement (met inschrijfknop) en per leraar
```

## 4. Wat staat waar, en voor wie?
| Onderdeel | Wat staat erop | Vooral voor |
|---|---|---|
| **Home** | Korte uitleg wie we zijn, een grote foto van Dhammaramsi, de knop "Eerste keer?", het blok "Eerstvolgende activiteiten", de keuze per formaat (avond / dag / weekend / retraite), inschrijven op de nieuwsbrief | Iedereen |
| **Agenda** | Alle activiteiten als lijst of maandkalender, met filters (type, taal, locatie, leraar), "Toevoegen aan mijn agenda" en abonneren op de agenda (zie D8) | Vaste mediteerders, iedereen die een datum zoekt |
| **Mediteren met ons** | Per formaat een pagina met uitleg, prijs, locatie, en automatisch de komende data uit de agenda | Iedereen die wil deelnemen |
| ↳ Wekelijkse sessies | Avonden per locatie (Brussel – Montgomery, Bosvoorde, …) en online | Wie dicht bij huis wil mediteren |
| ↳ Meditatiedagen | Dagretraites, ook voor beginners, en de **veyyavacca-dagen**: de activiteiten op die dagen zijn een ideale gelegenheid om meditatie tijdens dagelijkse activiteiten te oefenen | Wie wil proeven, wie meditatie in het dagelijks leven wil oefenen |
| ↳ Weekends | Intensieve weekends en het studie- en meditatieweekend | Wie al wat ervaring heeft |
| ↳ Intensieve retraites | Alle langere retraites. Uitleg over de types (Mahasi, Abhidhamma, Sutta, Metta, zelfretraite) en een filter per type | Ervaren mediteerders |
| ↳ Persoonlijk verblijf | Individuele en meditatieve verblijven in Dhammaramsi | Wie op eigen ritme wil komen |
| ↳ Jongeren en kinderen | Cursussen voor jongeren, de dag voor kinderen | Ouders, jongeren |
| **Eerste keer?** | Wat is Vipassana (ook: niet alleen Goenka, open voor iedereen), hoe verloopt een retraite, praktisch (wat meebrengen, leefregels, eten), prijzen en het principe van dāna, hoe inschrijven, veelgestelde vragen | Nieuwkomers |
| **Dhammaramsi** | Het centrum, de accommodatie (kamers, slaapzalen), hoe er geraken (trein, auto), foto's van het centrum en de omgeving | Deelnemers aan dagen, weekends en retraites |
| **Dhamma-bronnen** | Lezingen en audio (te filteren per leraar), de bibliotheek, publicaties | Wie verder wil studeren |
| **Over ons** | Traditie en geschiedenis, de leraren (elk een eigen pagina), de lekenbegeleiders, nieuws, contact | Wie wil weten wie we zijn |
| **Steun ons** (bovenbalk en footer) | Giften en dāna, vrijwilligerswerk (met een link naar de veyyavacca-dagen bij Meditatiedagen) | Wie wil helpen |
| **Login vrijwilligers** (footer) | Interne informatie per retraite (retraitedirecteur, keuken, vertaler, …), zie R11 | Vrijwilligers |

## 5. Typische routes van bezoekers
| Bezoeker | Route | Klikken |
|---|---|---|
| Nieuwkomer | Home → "Eerste keer?" → "Hoe verloopt een retraite?" → knop "Bekijk de komende meditatiedagen" → evenement → Inschrijven | 4–5 |
| Vaste mediteerder | Home → blok "Eerstvolgende activiteiten" → evenement → Inschrijven | 2–3 |
| Iemand die een datum zoekt | Agenda → filter (bv. "Weekends") → evenement → Inschrijven | 3 |
| Iemand die een lezing zoekt | Dhamma-bronnen → Lezingen en audio → filter op leraar | 2–3 |
| Iemand die wil helpen | knop "Steun ons" (altijd zichtbaar) | 1 |

## 6. Oude menu-items → nieuwe plaats
Deze tabel helpt bij het verhuizen van de inhoud. Elk oud adres moet later **doorverwijzen** (*301-redirect*) naar de nieuwe pagina, zodat bezoekers en Google niet op een "pagina niet gevonden" uitkomen. Dat is belangrijk voor de positie in Google (R15).

| Huidig menu-item (FR / NL) | Nieuwe plaats |
|---|---|
| Actualités / Nieuws | Over ons › Nieuws |
| Historique / Geschiedenis | Over ons › Traditie en geschiedenis |
| Centre Dhammaramsi / Dhammaramsi Centrum | Dhammaramsi › Het centrum |
| Nos enseignants / Onze leraren | Over ons › Leraren (+ een pagina per leraar) |
| Accompagnateurs laïcs / Lekenbegeleiders | Over ons › Lekenbegeleiders |
| La méditation Vipassana / Vipassana meditatie | Eerste keer? › Wat is Vipassana? |
| Retraites Mahasi / Mahasi retraites | Mediteren met ons › Intensieve retraites (uitleg over het type + filter) |
| Retraites Abhidhamma / Abhidhamma retraites | Mediteren met ons › Intensieve retraites (idem) |
| Retraites suttas et méditation / Sutta retraite | Mediteren met ons › Intensieve retraites (idem) |
| Retraites Metta / Metta retraites | Mediteren met ons › Intensieve retraites (idem) |
| Photos / Beelden | Dhammaramsi › Foto's |
| Agenda / Agenda 2027 | Agenda |
| Retraites intensives / Intensieve retraites | Mediteren met ons › Intensieve retraites |
| Weekends intensifs / Intensieve weekends | Mediteren met ons › Weekends |
| Weekend d'étude et de méditation / Meditatie en studie weekend | Mediteren met ons › Weekends |
| Journées intensives / Dag programma meditatie | Mediteren met ons › Meditatiedagen |
| Stages pour jeunes / Cursus voor jongeren | Mediteren met ons › Jongeren en kinderen |
| Familiarisation aux bases de la culture bouddhiste (enfants) / Kennismaking … (dag voor kinderen) | Mediteren met ons › Jongeren en kinderen |
| Séjours individuels / Individuele verblijven | Mediteren met ons › Persoonlijk verblijf |
| Séjours méditatifs / Meditatie verblijven | Mediteren met ons › Persoonlijk verblijf |
| Soirées hebdomadaires / Wekelijkse sessies | Mediteren met ons › Wekelijkse sessies |
| Soirées en ligne / Online sessies | Mediteren met ons › Wekelijkse sessies (online) |
| Journées veyyavacca / Veyyavacca dagen | Mediteren met ons › Meditatiedagen (meditatie oefenen tijdens dagelijkse activiteiten) |
| Bibliothèque / Bibliotheek | Dhamma-bronnen › Bibliotheek |
| Publications / Publicaties | Dhamma-bronnen › Publicaties |
| Enseignements audio / Lezingen | Dhamma-bronnen › Lezingen en audio |
| Contact | Over ons › Contact (+ footer) |
| Don/Bénévolat (footer) | Steun ons (bovenbalk + footer) |
| Politique de confidentialité / Privacybeleid (footer) | Footer › Privacy en cookies |
| Losse retraitepagina's (bv. Retraite de Carnaval, Lenteretraite, Zomerretraite) | Automatische evenementpagina's in de agenda |

## 7. Nog te bespreken
- **Namen van de menu-items** in elke taal (bv. "Mediteren met ons" / « Méditer avec nous » / "Meditate with us"). Liefst korte, gewone woorden, en nagekeken door moedertaalsprekers (zie ook de opmerking over zoekwoorden per taal in 03).
- **Blijft de Duitse versie?** (open vraag 8 in [06 – Open vragen](06-open-questions.md))
- **Is "Nieuws" nog nodig**, of volstaan de agenda en de nieuwsbrief?
- **Welke locaties** komen bij de wekelijkse sessies (Brussel – Montgomery, Bosvoorde, Luik?, online)?
- **Wat met oude retraitepagina's** van vorige jaren: archiveren, doorverwijzen of verwijderen?
- **Testen met echte gebruikers** (stap 6 in [07 – Werkwijze](07-way-of-working.md)): laat een paar mensen (een nieuwkomer, een vaste mediteerder, een vrijwilliger) een opdracht uitvoeren, bv. "Zoek de eerstvolgende meditatiedag en schrijf je in", en kijk waar ze vastlopen.
