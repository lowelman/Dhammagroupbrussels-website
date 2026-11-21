# 08 – Vertaalworkflow

Alle projectdocumenten bestaan in **3 talen**, met dezelfde bestandsnamen:
- `docs/en/` – Engels (**hoofdversie**)
- `docs/fr/` – Frans
- `docs/nl/` – Nederlands

De drie versies moeten altijd dezelfde inhoud hebben.

## Bijdragen
1. Open het document in **je eigen taal** (en, fr of nl).
2. Voeg tekst toe of pas tekst aan. Pas telkens maar **één taalversie** van een bestand aan.
3. Voer de synchronisatie uit (zie hieronder), of vraag Lowie om het te doen.

## Synchroniseren met Claude Code (nu)
Typ in Claude Code:

```
/sync-translations
```

Wat er gebeurt:
1. Een script (`tools/sync-status.ps1`) vergelijkt elk bestand met zijn "vingerafdruk" (hash) van de vorige synchronisatie, die bewaard is in `docs/.sync-state.json`. Zo weet het welke taalversies gewijzigd zijn.
2. Voor elk gewijzigd bestand vertaalt Claude **alleen de gewijzigde stukken** naar de andere twee talen. De rest van de tekst blijft onaangeroerd.
3. Als hetzelfde bestand sinds de vorige synchronisatie in twee of drie talen gewijzigd is, voegt Claude de wijzigingen samen als dat kan, of vraagt het welke versie voorrang krijgt. Er wordt niets stilzwijgend overschreven.
4. De vingerafdrukken worden bijgewerkt en Claude toont een korte samenvatting.

## Vertaalregels
- Boeddhistische en Pāli-termen worden **niet** vertaald (dāna, Vipassana, Sayadaw, Dhamma, veyyavacca, …).
- Namen, adressen, prijzen, data, links en e-mailadressen blijven exact gelijk.
- Frans: Belgisch Frans. Nederlands: Vlaams/Belgisch Nederlands.
- Titels en structuur blijven in alle drie de versies gelijk.

## Later: automatisch met GitHub Actions
Zodra het project op GitHub staat, kan een *GitHub Action* (een script dat GitHub automatisch uitvoert) hetzelfde doen bij elke push: gewijzigde documenten detecteren, ze vertalen via de Claude API of DeepL, en een *pull request* openen (een voorstel tot wijziging), zodat iemand de vertaling kan nakijken. Daarvoor is een API-sleutel nodig (bewaard als GitHub Secret), met een kleine kost per vertaling. Nog niet gebouwd.
