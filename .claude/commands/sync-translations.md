---
description: Sync the project documents between English, French and Dutch (translate only what changed)
---

Synchronise the trilingual project documents in `docs/en/`, `docs/fr/` and `docs/nl/`.

1. Run `powershell -ExecutionPolicy Bypass -File tools/sync-status.ps1` to see which files changed since the last sync. The output lists, per file, the status of each language: `unchanged`, `changed`, `new` (not in the sync state yet) or `missing`.

2. If everything is `unchanged`, tell the user (in Dutch) that everything is in sync and stop.

3. For every file where exactly ONE language is `changed` (or `new`):
   - Read the changed version and the two other versions.
   - Find the sections/lines that differ in content (compare section by section, using the headings, since the structure is identical in all languages).
   - Translate ONLY those added, changed or removed parts into the other two files. Do not rewrite or "improve" text that did not change.

4. If a file exists in only one or two languages (`missing` for the others), create the missing versions as full translations, and add the file to the table in `README.md` (all three columns).

5. If TWO OR THREE languages of the same file are `changed`:
   - If the changes are in different sections, merge them: translate each change into the other languages.
   - If the same section was changed differently in several languages, do not guess. Show the user the conflicting versions and ask which one wins (use AskUserQuestion).

6. Translation rules:
   - Do not translate Buddhist/Pāli terms (dāna, Vipassana, Sayadaw, Dhamma, veyyavacca, …).
   - Keep names, addresses, prices, dates, links, file names and e-mail addresses exactly the same.
   - French: Belgian French. Dutch: Flemish Dutch. English: neutral international English.
   - Keep the headings and structure identical in all three versions.

7. When done, run `powershell -ExecutionPolicy Bypass -File tools/sync-status.ps1 -Update` to record the new state.

8. Give the user a short summary in Dutch: which files were synced, from which language, and what was translated.
