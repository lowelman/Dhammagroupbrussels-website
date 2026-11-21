# 05 – Decisions

> Decision log. Every decision gets a number, date, what was decided, why, the alternatives, and who decided.
> Status: **Proposed** (to be confirmed by the team) · **Accepted** · **Replaced** (by a later decision).

| # | Date | Decision | Why | Alternatives | Who | Status |
|---|---|---|---|---|---|---|
| D1 | 2026-11-20 | Project documents are Markdown files in a project folder, later put on GitHub | Version history, one place for documents and code, works with Claude Code | Google Drive, Claude Docs | Lowie | Accepted |
| D2 | 2026-11-21 | English is the main language of the documents; everything is kept in sync in French and Dutch | Team is French- and Dutch-speaking; English is neutral and the main version | Dutch main version + only partial French translation | Lowie | Accepted |
| D3 | 2026-11-21 | Translations are synced with the `/sync-translations` command in Claude Code; later automatically with a GitHub Action | Simple and free to start; automation once on GitHub | Fully automatic translation on save (complex, paid API) | Lowie | Accepted |
| D4 | 2026-11-21 | Contributions may be written in any of the 3 languages; the sync command translates them to the other 2 | Everyone can contribute in their own language | Only write in English | Lowie | Accepted |
| D5 | 2026-11-20 | Preference: keep WordPress and modernise it (new theme, agenda plugin, registration + payment) | WordPress has all needed functionality; volunteers can maintain it | Custom-built site, static site + external booking | Lowie | Proposed |
| D6 | 2026-11-21 | The GitHub repository will be **private** | Documents contain names and internal information | Public repository | Lowie | Proposed |
| D7 | 2026-11-21 | Only the **document maintainer** (for now Lowie) edits the `.md` files in `docs/`. The other technical team members submit their ideas, remarks, corrections and questions via a **GitHub Issue** using the form "Input for the project documents". The maintainer processes the issue and closes it with a reference to the change (`Closes #nr`). How input from non-technical people is collected will be decided later | One "architect" keeps the documents consistent, avoids conflicting edits and keeps the translation sync clean; every idea stays traceable | Everyone edits the documents themselves; input via e-mail or separate files | Lowie | Proposed |
