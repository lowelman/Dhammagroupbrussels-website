# Een betere agenda, die bezoekers in hun eigen agenda kunnen zetten

*Vraag en antwoord van 2026-12-07. Persoonlijke naslag, geen beslissing (zie [README](README.md)).*

## Vraag
De huidige website heeft een agendapagina die manueel aangemaakt wordt en in feite uit één groot tekstvak bestaat. Ze verwijst naar activiteiten die ook in het menu "Activiteiten" terug te vinden zijn. Dat is een omslachtige manier van werken, en er sluipen veel fouten in: links op de agendapagina die naar de verkeerde pagina wijzen, en activiteiten op de agendapagina die niet terug te vinden zijn onder "Activiteiten".

Wat is een betere en modernere manier om een agenda te maken op de website, die de bezoeker indien mogelijk ook de mogelijkheid geeft om de agenda in zijn eigen agenda te importeren?

## Antwoord
De modernere manier is een **agenda-plugin**. In plaats van één groot tekstvak met de hand bij te houden, maak je **elke activiteit één keer aan als "evenement"**, met vaste velden. De website bouwt daaruit zelf de agendapagina, de lijsten onder "Activiteiten" en de knoppen om de activiteit in je eigen agenda te zetten. (Dit sluit aan bij beslissing D8 in [05 – Beslissingen](../nl/05-decisions.md).)

### Hoe het werkt
Een evenement is een soort "fiche" met vaste velden, bijvoorbeeld:

| Veld | Voorbeeld |
|---|---|
| Titel | Vipassana weekend |
| Begin / einde | 04/12/2026 19:00 – 06/12/2026 16:00 |
| Categorie (type activiteit) | Intensieve weekends |
| Locatie | Dhammaramsi, Rivière (met adres en kaartje) |
| Leraar, taal, vertaling | Sayadaw U Nyanavuddha, online, EN → NL |
| Prijs | … |
| Inschrijflink | (formulier of later het inschrijvingssysteem) |
| Beschrijving | Tekst, foto |

Uit die gegevens maakt de website automatisch:
- **de agendapagina**, als lijst of maandkalender, met filters (type, taal, locatie). Voorbije activiteiten verdwijnen vanzelf;
- **de pagina's onder "Activiteiten"**: de pagina "Intensieve weekends" toont bijvoorbeeld automatisch alle evenementen uit die categorie;
- **een eigen pagina per evenement** met alle details en de inschrijfknop;
- **eventueel een blok op de homepage** met "eerstvolgende activiteiten".

### Waarom de huidige fouten dan verdwijnen
| Probleem vandaag | Met een agenda-plugin |
|---|---|
| Links op de agenda wijzen naar de verkeerde pagina | De links worden automatisch gemaakt vanuit het evenement zelf. Niemand typt nog een link. |
| Een activiteit staat in de agenda, maar niet onder "Activiteiten" (of omgekeerd) | Er is maar **één bron**: het evenement verschijnt automatisch op beide plaatsen. |
| Een datum aanpassen moet op meerdere plaatsen | Je past het één keer aan in het evenement, en het is overal gewijzigd. |
| Elk jaar alles opnieuw intypen | Een evenement van vorig jaar **dupliceren** en alleen de datum en de leraar aanpassen. Wekelijkse sessies kunnen als **terugkerend evenement** ("elke dinsdag"). |
| Een oud formulier blijft "onzichtbaar" in de code staan | Er is geen losse HTML-code meer om te bewerken, dus ook geen achtergebleven links. |

### In je eigen agenda zetten
Goede agenda-plugins bieden twee mogelijkheden:

1. **Eén activiteit toevoegen**, met een knop "Toevoegen aan Google Calendar" of "Download .ics" (voor Outlook en Apple). De bezoeker heeft die ene activiteit dan in zijn agenda. Een kopie wordt niet automatisch bijgewerkt als de datum later verandert.
2. **Abonneren op de hele agenda (ICS-feed)**: de bezoeker voegt één link toe aan zijn agenda-app. Nieuwe activiteiten en wijzigingen komen er **automatisch** bij. Dat kan ook per categorie, bv. alleen de retraites.
   - Let op: Google Calendar haalt zo'n abonnement maar enkele keren per dag op. Een wijziging is dus niet meteen zichtbaar, maar wel binnen ongeveer een dag.

### Mogelijke plugins
| Plugin | Sterke punten | Aandachtspunten |
|---|---|---|
| **The Events Calendar** | Heel populair, verzorgde lijst- en maandweergave, "toevoegen aan agenda" en ICS-export | Terugkerende evenementen, uitgebreide filters en extra weergaven zitten in de betalende **Pro**-versie |
| **Events Manager** | Gratis versie al uitgebreid (ook terugkerende evenementen en een ICS-feed), en **inschrijvingen zitten ingebouwd** | Ziet er standaard soberder uit; de betaalfuncties zitten in de Pro-versie |
| Andere (bv. *Modern Events Calendar*, *Sugar Calendar*) | Ook mogelijk | Te vergelijken |

Twee punten om op te letten bij de keuze:
- **Meertaligheid:** jullie gebruiken Polylang. Niet elke agenda-plugin werkt even goed samen met Polylang. Test dat dus op de testsite: hetzelfde evenement in FR, NL en EN, gekoppeld aan elkaar.
- **Samenhang met het inschrijvingssysteem:** de agenda-plugin en de inschrijvingsplugin moeten goed samenwerken. Bij optie B (bestaande plugin + kleine eigen uitbreiding, zie D9) kan het slim zijn om ze samen te kiezen. Events Manager doet bijvoorbeeld agenda én inschrijvingen in één plugin. Je kunt ook een agenda-plugin kiezen die naar een apart inschrijfformulier linkt.

Het beste test je 2 agenda-plugins op de testsite met een paar echte activiteiten van de huidige agenda: een retraite, een weekend en de wekelijkse sessies, in drie talen. Zo zie je snel welke het best werkt voor de vrijwilligers die de agenda invoeren.
