# 05 – Décisions

> Journal des décisions. Chaque décision reçoit un numéro, une date, ce qui a été décidé, pourquoi, les alternatives et qui a décidé.
> Statut : **Proposée** (à confirmer par l'équipe) · **Acceptée** · **Remplacée** (par une décision ultérieure).

| # | Date | Décision | Pourquoi | Alternatives | Qui | Statut |
|---|---|---|---|---|---|---|
| D1 | 2026-11-20 | Les documents du projet sont des fichiers Markdown dans un dossier de projet, plus tard sur GitHub | Historique des versions, un seul endroit pour les documents et le code, fonctionne avec Claude Code | Google Drive, Claude Docs | Lowie | Acceptée |
| D2 | 2026-11-21 | L'anglais est la langue principale des documents ; tout est tenu à jour en français et en néerlandais | L'équipe est francophone et néerlandophone ; l'anglais est neutre et sert de version principale | Version principale en néerlandais + traduction française partielle seulement | Lowie | Acceptée |
| D3 | 2026-11-21 | Les traductions sont synchronisées avec la commande `/sync-translations` dans Claude Code ; plus tard automatiquement avec une GitHub Action | Simple et gratuit pour commencer ; automatisation une fois sur GitHub | Traduction entièrement automatique à l'enregistrement (complexe, API payante) | Lowie | Acceptée |
| D4 | 2026-11-21 | Les contributions peuvent être écrites dans l'une des 3 langues ; la commande de synchronisation les traduit dans les 2 autres | Chacun peut contribuer dans sa propre langue | Écrire uniquement en anglais | Lowie | Acceptée |
| D5 | 2026-11-20 | Préférence : garder WordPress et le moderniser (nouveau thème, plugin d'agenda, inscription + paiement) | WordPress a toutes les fonctionnalités nécessaires ; les bénévoles peuvent le gérer | Site sur mesure, site statique + plateforme de réservation externe | Lowie | Proposée |
| D6 | 2026-11-21 | Le dépôt GitHub sera **privé** | Les documents contiennent des noms et des informations internes | Dépôt public | Lowie | Proposée |
| D7 | 2026-11-21 | Seul le **responsable des documents** (pour l'instant Lowie) modifie les fichiers `.md` dans `docs/`. Les autres membres techniques de l'équipe soumettent leurs idées, remarques, corrections et questions via une **GitHub Issue** avec le formulaire « Input for the project documents ». Le responsable traite l'issue et la clôture avec une référence à la modification (`Closes #nr`). La manière de recueillir les contributions des personnes non techniques sera décidée plus tard | Un seul « architecte » garde les documents cohérents, évite les modifications contradictoires et garde la synchronisation des traductions propre ; chaque idée reste traçable | Chacun modifie lui-même les documents ; contributions par e-mail ou fichiers séparés | Lowie | Proposée |
