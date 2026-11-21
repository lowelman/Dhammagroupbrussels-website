# 08 – Processus de traduction

Tous les documents du projet existent en **3 langues**, avec les mêmes noms de fichiers :
- `docs/en/` – anglais (**version principale**)
- `docs/fr/` – français
- `docs/nl/` – néerlandais

Les trois versions doivent toujours avoir le même contenu.

## Contribuer
1. Ouvrez le document dans **votre propre langue** (en, fr ou nl).
2. Ajoutez ou modifiez du texte. Ne modifiez qu'**une seule version linguistique** d'un fichier à la fois.
3. Lancez la synchronisation (voir ci-dessous), ou demandez à Lowie de le faire.

## Synchroniser avec Claude Code (maintenant)
Dans Claude Code, tapez :

```
/sync-translations
```

Ce qui se passe :
1. Un script (`tools/sync-status.ps1`) compare chaque fichier avec son « empreinte » (hash) de la dernière synchronisation, enregistrée dans `docs/.sync-state.json`. Il sait ainsi quelles versions linguistiques ont été modifiées.
2. Pour chaque fichier modifié, Claude traduit **uniquement les parties modifiées** dans les deux autres langues. Le reste du texte n'est pas touché.
3. Si le même fichier a été modifié dans deux ou trois langues depuis la dernière synchronisation, Claude fusionne les modifications si possible, ou demande quelle version l'emporte. Rien n'est écrasé sans prévenir.
4. Les empreintes sont mises à jour et Claude affiche un court résumé.

## Règles de traduction
- Les termes bouddhistes et pali ne sont **pas** traduits (dāna, Vipassana, Sayadaw, Dhamma, veyyavacca, …).
- Les noms, adresses, prix, dates, liens et adresses e-mail restent exactement identiques.
- Français : français de Belgique. Néerlandais : néerlandais de Flandre/Belgique.
- Les titres et la structure restent identiques dans les trois versions.

## Plus tard : automatique avec GitHub Actions
Une fois le projet sur GitHub, une *GitHub Action* (un script que GitHub exécute automatiquement) peut faire la même chose à chaque push : détecter les documents modifiés, les traduire via l'API Claude ou DeepL, et ouvrir une *pull request* (une proposition de modification) pour que quelqu'un puisse relire la traduction. Cela demande une clé API (enregistrée comme GitHub Secret), avec un petit coût par traduction. Pas encore construit.
