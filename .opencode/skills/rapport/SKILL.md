---
name: Rapport structuré
description: Produire un rapport final structuré, factuel et vérifiable (Markdown dans la conversation). À charger avant de rendre la réponse finale d'une tâche, en particulier pour l'orchestrateur.
---
# Rapport structuré

Utilise ce skill pour rédiger ta réponse finale quand la tâche a mobilisé plusieurs étapes ou agents. Le rapport est rendu **en Markdown dans la conversation** ; ne crée pas de fichier sauf demande explicite.

## Structure obligatoire

1. **Titre + date** : `## <Objet du rapport> — JJ/MM/AAAA`
2. **Résumé exécutif** : 2 à 4 phrases. Ce qui est livré, où, et l'état (terminé / partiel / bloqué).
3. **Ce qui a été fait** : tableau `| Élément | Action | Résultat |` — une ligne par fichier, agent ou lot de modifications (chemin exact ou nom d'agent).
4. **Décisions techniques** : puces courtes au format *"choix → raison"*. Uniquement les décisions qui ont un impact réel.
5. **Vérifications** : ce qui a été réellement exécuté (commande, test, mesure) et le résultat (PASS/FAIL, chiffres). Distingue clairement **vérifié** et **non vérifié**.
6. **Risques et limites** : ce qui reste fragile, non couvert ou supposé.
7. **Prochaines étapes** : actions concrètes, avec le responsable (`@dev-lead`, `@learning`, ou l'utilisateur).

## Règles de rédaction
- **Factuel uniquement** : n'annonce jamais un résultat que tu n'as pas observé. Si quelque chose n'a pas été testé, écris-le.
- Cite les chemins exacts des fichiers et, si utile, les numéros de ligne.
- Un chiffre mesuré vaut mieux qu'un adjectif : « 21/21 contrastes conformes » plutôt que « bon contraste ».
- Une info par puce, pas de paragraphes narratifs.
- Signale explicitement les points ouverts et les échecs connus, sans les enjoliver.
- Longueur maîtrisée : un rapport doit se lire en une minute. Détaille en annexe seulement si nécessaire.
- Réponds en français.

## Modèle minimal
```markdown
## <Objet> — JJ/MM/AAAA
**Résumé** : ...

### Ce qui a été fait
| Élément | Action | Résultat |
|---|---|---|

### Décisions techniques
- <choix> → <raison>

### Vérifications
- <commande / test> → <résultat mesuré>

### Risques et limites
- ...

### Prochaines étapes
- ...
```
