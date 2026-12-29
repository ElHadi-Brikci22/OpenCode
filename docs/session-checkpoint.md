# Checkpoint contexte (75 %) — procédure canonique

## Principe

Couplage de deux mécanismes au même seuil de 75 % :

1. **Compaction native OpenCode, réglée à 75 %** : `"compaction": { "auto": true, "buffer": "25%", "keep": { "tokens": 15000 } }` dans `opencode.jsonc` (dépôt et global OpenCode). `buffer` est la part de la fenêtre de contexte gardée libre : avec `buffer: "25%"`, la compaction automatique se déclenche à 75 % d'occupation. Sur la fenêtre du modèle courant (1 048 576 tokens), le seuil est ≈ 786 k tokens. Les valeurs par défaut natives sont `auto: true`, `keep: { "tokens": 15000 }`, `buffer: "15%"` ; seul `buffer` est donc modifié. Cette compaction est **lossy** (avec perte) et **en session** : elle résume l'historique dans la même session, sans garantie de fidélité totale. Il n'existe pas d'équivalent dans `muse/settings.json`.
2. **Fichier Markdown persistant et auditable dans le projet** : un résumé daté écrit dans `docs/session-history/` du projet courant. Il survit à la session, il est relisable, diffable et versionnable. C'est lui l'ancre fiable ; la compaction native n'est qu'un filet de sécurité en session.

Les deux mécanismes visent le même seuil (75 %) pour ne pas perdre d'information entre le déclenchement et la sauvegarde.

## Déclencheurs

- Indicateur UI ≥ 75 % de contexte utilisé.
- Compaction automatique imminente (buffer 25 % atteint : la compaction native va se produire).
- Commande manuelle `/checkpoint` à tout moment (voir « Commande /checkpoint » ci-dessous).
- Demande explicite de l'utilisateur : « checkpoint », « sauvegarde la session », ou équivalent.

## Étape 1 — Finir sans déborder

Terminer **uniquement** la tâche atomique en cours (l'unité de travail minimale en cours d'exécution) : pas de nouveau lot, pas de nouveau subagent sauf finition indispensable. Si la tâche atomique ne tient pas dans la marge restante, s'arrêter au prochain point d'arrêt sûr et le décrire exactement dans le résumé : fichiers modifiés non commités (chemins exacts), commande ou action interrompue, état atteint.

Règle par agent (voir les fichiers d'agents) :

- Orchestrateur : aucun nouveau lancement après le seuil, hors finition et collecte des mini-rapports ; il rédige le fichier MD.
- Dev-lead : termine les lots atomiques N2 en cours, aucun nouveau lot, transmet mini-rapports (partiels inclus) + liste exacte des fichiers modifiés non commités.
- Agents exécutants : terminent l'unité atomique minimale en cours, puis rendent leur mini-rapport avec l'état exact.

## Étape 2 — Collecter les mini-rapports

Collecter les mini-rapports de **tous** les agents actifs, selon le schéma existant du skill `rapport` (Tâche / Modèle utilisé / Changement de modèle / Fichiers / Actions réalisées / Vérifications / Échecs et points ouverts / Risques / Point de reprise), **y compris les mini-rapports partiels** des agents interrompus. Aucun mini-rapport ne doit être perdu : le supérieur les consolide sans perte.

## Étape 3 — Écrire le résumé Markdown dans `docs/session-history/`

Écrire le résumé dans `docs/session-history/AAAA-MM-JJ-HHMM-<slug>.md` du **projet courant** (créer le dossier `docs/session-history/` s'il est absent). Le squelette est `docs/session-history/TEMPLATE.md`. Sections obligatoires, dans cet ordre :

### Méta

- Date/heure du checkpoint ;
- Id de session si connu ;
- Modèle(s) utilisé(s) et basculements éventuels ;
- Pourcentage de contexte déclencheur, ou « manuel » si déclenchement manuel ;
- Branche + HEAD git au moment du checkpoint.

### Objectif de la session

Objectif initial de la session, en une ou deux phrases factuelles.

### Discussions & décisions

Chronologie courte des discussions ; chaque décision avec sa raison (« choix → raison »).

### Actions réalisées

Par agent : fichiers exacts créés/modifiés/supprimés, vérifications effectuées et résultats mesurés (chiffres, pas d'à-peu-près).

### État git

`git status` au moment du checkpoint, commits créés dans la session le cas échéant, push fait ou non (et vers quelle branche/remote).

### Points ouverts & risques

Ce qui reste à faire, ce qui est fragile, non vérifié ou supposé.

### Point de reprise

Prochaine action exacte à exécuter, et fichiers à relire en premier.

### Prompt de reprise

Bloc copiable, littéralement :

```text
Lis <chemin du fichier docs/session-history/AAAA-MM-JJ-HHMM-<slug>.md> en premier, confirme le point de reprise en 3 lignes, puis continue.
```

**Règle absolue** : aucun secret, aucune valeur de clé dans le fichier. Noms de variables uniquement (par exemple `GOOGLE_API_KEY`), jamais les valeurs.

## Étape 4 — Alléger / réinitialiser

Par ordre de préférence :

- **(a) Nouvelle session propre** : créer une session (UI, ou API `POST /api/session` si l'environnement l'expose) intitulée « Reprise — <slug> », dont le premier message est le prompt de reprise de l'étape 3. L'ancienne session est conservée intacte comme historique ; elle n'est **jamais supprimée sans validation explicite** de l'utilisateur.
- **(b) À défaut, compaction manuelle dans la même session** : `POST /api/session/{sessionID}/compact` ou commande UI équivalente. Le fichier MD reste alors l'ancre persistante, puisque la compaction native est lossy.

## Étape 5 — Reprise

La session de reprise lit le fichier MD en premier, confirme le point de reprise en ≤ 3 lignes, puis exécute la prochaine action indiquée dans « Point de reprise ». **Append-only** : chaque checkpoint crée un **nouveau** fichier daté ; jamais d'écrasement d'un fichier d'historique existant.

## Commande /checkpoint

- Côté OpenCode : la commande `/checkpoint` vivra dans `.opencode/commands/checkpoint.md` (format de commande OpenCode vérifié). Ce fichier est créé dans un lot séparé (lot dev-front), pas dans le lot qui installe cette procédure.
- Côté Muse : `muse/commands/checkpoint.md` est une **copie d'archivage du protocole** (référence du protocole). Son chargement automatique par Muse n'est **pas garanti** : ne pas le présenter comme une commande Muse fonctionnelle.

## Limites assumées

- Pas de surveillance token-par-token par les agents : le déclenchement repose sur l'indicateur UI (≥ 75 %), sur la compaction native (buffer 25 %) ou sur une action manuelle (`/checkpoint` ou demande explicite).
- La qualité du résumé dépend des mini-rapports collectés à l'étape 2 : un mini-rapport manquant ou lacunaire dégrade le checkpoint.
- La compaction native est lossy : sans le fichier MD, des détails peuvent être perdus lors d'une compaction automatique non anticipée.
