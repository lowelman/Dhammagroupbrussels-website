# 05 – Beslissingen

> Beslissingslogboek. Elke beslissing krijgt een nummer, datum, wat er beslist is, waarom, de alternatieven en wie besliste.
> Status: **Voorgesteld** (te bevestigen door het team) · **Aanvaard** · **Vervangen** (door een latere beslissing).

| # | Datum | Beslissing | Waarom | Alternatieven | Wie | Status |
|---|---|---|---|---|---|---|
| D1 | 2026-11-20 | Projectdocumenten zijn Markdown-bestanden in een projectmap, later op GitHub | Versiegeschiedenis, één plek voor documenten en code, werkt met Claude Code | Google Drive, Claude Docs | Lowie | Aanvaard |
| D2 | 2026-11-21 | Engels is de hoofdtaal van de documenten; alles wordt synchroon gehouden in het Frans en Nederlands | Het team is Frans- en Nederlandstalig; Engels is neutraal en de hoofdversie | Nederlandse hoofdversie + slechts gedeeltelijke Franse vertaling | Lowie | Aanvaard |
| D3 | 2026-11-21 | Vertalingen worden gesynchroniseerd met het commando `/sync-translations` in Claude Code; later automatisch met een GitHub Action | Eenvoudig en gratis om te starten; automatisering eens op GitHub | Volledig automatisch vertalen bij opslaan (complex, betaalde API) | Lowie | Aanvaard |
| D4 | 2026-11-21 | Bijdragen mogen in elk van de 3 talen geschreven worden; het sync-commando vertaalt ze naar de andere 2 | Iedereen kan bijdragen in de eigen taal | Alleen in het Engels schrijven | Lowie | Aanvaard |
| D5 | 2026-11-20 | Voorkeur: WordPress behouden en moderniseren (nieuw thema, agenda-plugin, inschrijven + betalen) | WordPress heeft alle nodige functionaliteit; vrijwilligers kunnen het onderhouden | Maatwerksite, statische site + extern boekingsplatform | Lowie | Voorgesteld |
| D6 | 2026-11-21 | De GitHub-repository wordt **privé** | De documenten bevatten namen en interne informatie | Publieke repository | Lowie | Voorgesteld |
| D7 | 2026-11-21 | Alleen de **documentbeheerder** (voorlopig Lowie) past de `.md`-bestanden in `docs/` aan. De andere technische teamleden geven hun ideeën, opmerkingen, correcties en vragen via een **GitHub Issue** met het formulier "Input for the project documents". De beheerder verwerkt het issue en sluit het met een verwijzing naar de wijziging (`Closes #nr`). Hoe input van niet-technische mensen verzameld wordt, wordt later beslist | Eén "architect" houdt de documenten consistent, vermijdt tegenstrijdige wijzigingen en houdt de vertaalsynchronisatie zuiver; elk idee blijft traceerbaar | Iedereen past de documenten zelf aan; input via e-mail of losse bestanden | Lowie | Voorgesteld |
