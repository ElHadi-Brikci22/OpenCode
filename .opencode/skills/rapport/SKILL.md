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
8. **Basculements de modèle** : tableau `Heure | Agent | De → Vers | Raison (limite atteinte/expiration/erreur) | Impact (reprise depuis…)` — même si aucun basculement, écrire « Aucun basculement ». Pour l'orchestrateur uniquement : ajouter la section « Détail par agent » (tableau de synthèse Agent | Résultat | Modèle utilisé | Basculement, traçabilité par agent conservée).
9. **Checkpoint** (obligatoire pour l'orchestrateur) : si déclenché — seuil/mode (≥75 % ou manuel), chemin du fichier MD `docs/session-history/…`, allègement choisi ; sinon ligne « Aucun checkpoint ». Détail : `docs/session-checkpoint.md`.

## Règles de rédaction
- **Factuel uniquement** : n'annonce jamais un résultat que tu n'as pas observé. Si quelque chose n'a pas été testé, écris-le.
- Cite les chemins exacts des fichiers et, si utile, les numéros de ligne.
- Un chiffre mesuré vaut mieux qu'un adjectif : « 21/21 contrastes conformes » plutôt que « bon contraste ».
- Une info par puce, pas de paragraphes narratifs.
- Signale explicitement les points ouverts et les échecs connus, sans les enjoliver.
- Longueur maîtrisée : un rapport doit se lire en une minute. Détaille en annexe seulement si nécessaire.
- **Ne recopie pas les synthèses en prose** : le supérieur agrège/tranche, mais conserve la traçabilité par agent (tableau « Détail par agent » + annexe des mini-rapports des niveaux inférieurs transmis tels quels). Ne pas recopier en prose ≠ perdre un mini-rapport.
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

### Basculements de modèle
| Heure | Agent | De → Vers | Raison | Impact |
|---|---|---|---|---|
- <ou « Aucun basculement »>

### Checkpoint (orchestrateur uniquement)
- <seuil/mode déclencheur, chemin du fichier MD, allègement choisi — ou « Aucun checkpoint »>

### Détail par agent (orchestrateur uniquement)
| Agent | Résultat | Modèle utilisé | Basculement |
|---|---|---|---|
- <mini-rapports annexés tels quels>
```

## Annexe — Mini-rapport de sous-tâche (obligatoire)
Chaque agent exécutant termine TOUJOURS par son mini-rapport au format exact ci-dessous — chaque champ obligatoire, écrire « aucun » plutôt qu'omettre ; il réserve ses 2 dernières étapes à ce mini-rapport. Adaptation erp-analyst : « Fichiers » peut valoir « aucun — analyse seule », constat/lignes de log exactes exigés dans Actions/Vérifications. Le supérieur consolide sans en perdre : dev-lead annexe/transmet fidèlement ceux du N2 ; l'orchestrateur les joint au rapport global (tableau de synthèse + annexes telles quelles). Ne pas recopier en prose mais conserver la traçabilité par agent (tableau + annexes transmises telles quels).

Avant de rendre la main à ton supérieur, termine TOUJOURS par un mini-rapport au format exact ci-dessous — chaque champ obligatoire, écrire « aucun » plutôt qu'omettre. Réserve tes 2 dernières étapes à ce mini-rapport.
```
Mini-rapport — <agent> :
- Tâche :
- Modèle utilisé : <id réellement utilisé, ou « inconnu »> (+ modèle de départ si bascule)
- Changement de modèle : aucun | OUI — <heure ou « détecté à la reprise »>, <de> → <vers>, raison : limite atteinte/expiration/erreur, reprise depuis : <point>
- Fichiers : créés/modifiés/supprimés (chemins exacts) ou aucun
- Actions réalisées :
- Vérifications : <commande/test> → <résultat mesuré> ou « non vérifié : <raison> »
- Échecs et points ouverts :
- Risques :
- Point de reprise (si tâche interrompue/incomplète) : état actuel + prochaine action ; sinon « néant »
```
