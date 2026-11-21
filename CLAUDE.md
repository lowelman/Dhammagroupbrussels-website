# Project: Dhamma Group Brussels – new website

## Status
Phase 1 (inventory, ideas, planning). Do NOT start building the website (no WordPress setup, no theme or plugin code) until the user explicitly asks.

## Documentation
- Project documents live in `docs/en/` (English, MAIN version), `docs/fr/` (French) and `docs/nl/` (Dutch), with identical file names and identical structure/headings.
- The three language versions must always have the same content.
- **Editing docs: only ONE language.** When the user asks to edit a document in `docs/`, edit ONLY the Dutch version (`docs/nl/`), unless the user explicitly names another language. Do NOT apply the change to the other languages, and do NOT run `tools/sync-status.ps1 -Update` afterwards (that would mark the change as already translated, so `/sync-translations` would no longer detect it). The user translates later with `/sync-translations`.
- Translating between languages only happens through the `/sync-translations` workflow (`.claude/commands/sync-translations.md`), when the user asks for it.
- Every new decision goes into `05-decisions.md`. New ideas go into `03-ideas.md`, open questions into `06-open-questions.md`.
- Translation rules: do not translate Buddhist/Pāli terms (dāna, Vipassana, Sayadaw, Dhamma, veyyavacca, …); keep names, addresses, prices, dates, links and e-mail addresses exactly the same; Belgian French and Flemish Dutch.
- Do not copy personal e-mail addresses or phone numbers of volunteers into the documents.
- When a new document is added, add it to the table in `README.md`.

## Working with the user
- Explain things to the user in Dutch, in plain language (see the user's global CLAUDE.md).
- Docker: the user sets up Docker themselves; give step-by-step manual instructions, never write Docker files or run docker commands.
