# 09 – Inschrijvingen en bezetting

> Dit document beschrijft hoe het inschrijvingssysteem met de slaapplaatsen moet omgaan. Het doel is een **zo hoog mogelijke bezetting** van het centrum, met een systeem dat de inschrijvingscoördinator zo weinig mogelijk werk geeft.
>
> Achtergrond: zie het idee "Het aantal resterende plaatsen per categorie tonen" in [03 – Ideeën](03-ideas.md), vereisten R8 en R10 in [02 – Doelen en vereisten](02-goals-and-requirements.md), en "Belangrijke vereisten voor inschrijvingen" in [04 – Technologie en architectuur](04-technology-and-architecture.md).
>
> Velden met *(in te vullen)* moeten nog aangevuld worden met concrete gegevens.

## 1. Waarom dit complex is
Het automatiseren van de inschrijvingen is moeilijk door een combinatie van factoren:
- **De slaapzalen zijn niet even groot.** Een slaapzaal is dus geen vaste "eenheid" van plaatsen.
- **Mannen en vrouwen slapen apart.** De capaciteit moet per geslacht berekend worden, zowel in de slaapzalen als bij de eenpersoonskamers.
- **Niet iedereen komt voor de hele retraite.** Sommige mensen schrijven in voor een deel (bv. 5 van de 10 dagen). Een bed kan dan de ene helft van de retraite bezet zijn en de andere helft vrij.
- **Het doel is een maximale bezetting.** Een eenvoudig systeem (bv. "nog X plaatsen vrij") kan plaatsen verspillen. Voorbeeld: twee mensen die elk de helft van de retraite komen, kunnen samen één bed delen, maar alleen als het systeem per nacht rekent.

Daarom zijn er **ontwerpkeuzes** nodig (zie 4), en moet de coördinator **manueel kunnen ingrijpen** (zie 5).

## 2. Gegevens over de accommodatie
### 2.1 Slaapzalen
| Slaapzaal | Aantal bedden | Voor mannen / vrouwen / wisselend | Opmerkingen |
|---|---|---|---|
| *(in te vullen)* | | | |

### 2.2 Eenpersoonskamers
| | Aantal kamers | Opmerkingen |
|---|---|---|
| Mannen | *(in te vullen)* | |
| Vrouwen | *(in te vullen)* | |
| Wisselend (kan per retraite gekozen worden) | *(in te vullen)* | |

### 2.3 Plaatsen die niet voor deelnemers beschikbaar zijn
Bv. voor de leraar, vrijwilligers (veyyavacca), keuken, vertaler. *(in te vullen)*

## 3. Regels voor het inschrijvingssysteem
Regels die we aan het systeem willen opleggen. Voorbeelden van mogelijke regels (nog niet beslist):
- Minimaal aantal te boeken overnachtingen: *(in te vullen)*
- Toegelaten aankomst- en vertrekdagen (elke dag, of alleen bepaalde dagen): *(in te vullen)*
- Voorrang voor wie de hele retraite komt (bv. gedeeltelijke inschrijvingen pas definitief vanaf een bepaalde datum): *(in te vullen)*
- Eenpersoonskamers alleen voor bepaalde deelnemers of duur: *(in te vullen)*
- Hoe lang een plaats voorlopig vastgehouden wordt in afwachting van goedkeuring of betaling: *(in te vullen)*

## 4. Ontwerpkeuzes
| # | Keuze | Mogelijke opties |
|---|---|---|
| K1 | **Hoe rekent het systeem de capaciteit?** | a) per categorie (geslacht × kamertype), voor de hele retraite · b) per nacht en per categorie · c) per bed en per nacht |
| K2 | **Hoe flexibel is de duur van een verblijf?** | a) alleen de hele retraite · b) vaste blokken (bv. eerste helft / tweede helft / weekend) · c) vrije aankomst- en vertrekdag |
| K3 | **Wanneer worden bedden toegewezen?** | a) automatisch bij de inschrijving · b) het systeem telt alleen plaatsen, de coördinator verdeelt de bedden achteraf |
| K4 | **Liggen de slaapzalen vast per geslacht?** | a) vast · b) per retraite te kiezen, afhankelijk van de inschrijvingen |
| K5 | **Wat als een categorie volzet is?** | a) wachtlijst · b) een ander kamertype voorstellen (bv. slaapzaal in plaats van eenpersoonskamer) · c) beide |
| K6 | **Hoe hangt de bezetting samen met de goedkeuring (R10)?** | a) plaats voorlopig gereserveerd bij inschrijving · b) plaats pas gereserveerd na goedkeuring of betaling |

De keuzes hangen samen met de keuze van de inschrijvingsplugin (zie [04 – Technologie en architectuur](04-technology-and-architecture.md)): niet elke plugin kan per nacht of per bed rekenen. Beslissingen komen in [05 – Beslissingen](05-decisions.md).

## 5. Manueel ingrijpen
Ook als het systeem werkt, moet de coördinator kunnen ingrijpen naarmate de inschrijvingen binnenkomen, bijvoorbeeld:
- een overzicht zien van de bezetting **per nacht**, per slaapzaal en per geslacht;
- deelnemers verplaatsen naar een ander bed, een andere slaapzaal of een ander kamertype;
- de capaciteit tijdelijk aanpassen (bv. een extra matras, of een bed blokkeren);
- een slaapzaal voor een retraite aan mannen of vrouwen toewijzen;
- iemand van de wachtlijst manueel bevestigen;
- een regel uit 3 uitzonderlijk negeren voor één deelnemer.

## 6. Huidige werkwijze (vandaag)
> **Voorlopige versie.** Snel genoteerd door LH; wordt later verduidelijkt en aangevuld.

Zo verwerkt de inschrijvingscoördinator vandaag een inschrijving:

**A. Nieuwe inschrijving ontvangen (Google Forms)**
1. Er komt een **e-mail** binnen van Google Forms: er is een nieuw formulier ingevuld.
2. Open het formulier in Google Forms, ga naar het tabblad **Réponses** (Antwoorden) en klik op **Openen in Sheets**.
3. In de gekoppelde Google Sheet staat elke inschrijving op een eigen **rij**.
4. **Kopieer alle rijen** uit de sheet.

**B. Overzetten naar het "Tableau de Pascal"**

5. Open het **"Tableau de Pascal"** (spreadsheet gemaakt in OpenOffice / LibreOffice Calc) en **activeer de macro's**.
6. Open het tabblad **Formulaire des méditants**.
7. **Wis alles** onder de markering **Effacer**.
8. **Plak** alle gekopieerde rijen uit de Google Sheet.
9. Klik op de **Transfer**-knop:
   - naast **Bénévoles** → voor de vrijwilligers;
   - naast **Méditants** → voor de mediteerders.

**C. Afwerken**

10. Kies in het tabblad **Participants** manueel het **type kamer (CH)** voor elke deelnemer.
11. Open het tabblad **Caisse** (kas). *(vervolg in te vullen)*

**Nog te verduidelijken**
- Worden telkens **alle** rijen gekopieerd (ook de reeds verwerkte), of alleen de nieuwe?
- Wat gebeurt er precies bij "Transfer"? Worden dubbele inschrijvingen herkend?
- Wat betekent "CH" precies (chambre = kamertype?) en welke waarden zijn mogelijk?
- Wat gebeurt er in het tabblad **Caisse**, en welke stappen volgen daarna (bevestiging aan de deelnemer, betaling, beddenverdeling)?
- Is er één Google Form (en één sheet) per retraite, of één voor alles?

## 7. Open vragen
1. Hoe gebeurt de verdeling van de bedden vandaag in het "Tableau de Pascal"? Wat werkt goed en wat niet?
2. Hoe vaak komen gedeeltelijke inschrijvingen voor, en voor welke duur meestal?
3. Gebeurt het dat een slaapzaal van mannen naar vrouwen wisselt (of omgekeerd) afhankelijk van de inschrijvingen?
4. Hoeveel bedden zijn er gemiddeld nodig voor de leraar en de vrijwilligers?

## 8. Bronnen
- Idee van Laurent (A-14d) en opmerking van LH in [03 – Ideeën](03-ideas.md).
- Het "Tableau de Pascal" (nog in te kijken, zie [06 – Open vragen](06-open-questions.md), vraag 9).
