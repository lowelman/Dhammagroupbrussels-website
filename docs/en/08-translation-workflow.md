# 08 – Translation workflow

All project documents exist in **3 languages** with the same file names:
- `docs/en/` – English (**main version**)
- `docs/fr/` – French
- `docs/nl/` – Dutch

The three versions must always have the same content.

## Contributing
1. Open the document in **your own language** (en, fr or nl).
2. Add or change text. Only edit **one language version** of a file at a time.
3. Run the sync (see below), or ask Lowie to do it.

## Syncing with Claude Code (now)
In Claude Code, type:

```
/sync-translations
```

What happens:
1. A script (`tools/sync-status.ps1`) compares each file with its "fingerprint" (hash) from the last sync, stored in `docs/.sync-state.json`. This tells which language versions were changed.
2. For each changed file, Claude translates **only the changed parts** to the other two languages. The rest of the text is not touched.
3. If the same file was changed in two or three languages since the last sync, Claude merges the changes when possible, or asks which version wins. Nothing is overwritten silently.
4. The fingerprints are updated and Claude shows a short summary.

## Translation rules
- Buddhist and Pāli terms are **not** translated (dāna, Vipassana, Sayadaw, Dhamma, veyyavacca, …).
- Names, addresses, prices, dates, links and e-mail addresses stay exactly the same.
- French: Belgian French. Dutch: Flemish/Belgian Dutch.
- Headings and structure stay the same in all three versions.

## Later: automatic with GitHub Actions
Once the project is on GitHub, a *GitHub Action* (a script that GitHub runs automatically) can do the same at every push: detect changed documents, translate them via the Claude API or DeepL, and open a *pull request* (a proposal for changes) so someone can review the translation. This needs an API key (stored as a GitHub Secret) and has a small cost per translation. Not built yet.
