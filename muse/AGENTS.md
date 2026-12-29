# Contexte Global & Standards de Travail

## Profil & Domaines d'intervention
1. **Support Technique & Analyse ERP (Data Master)**
   - Focus : Symphony ERP GOLD / Aldata KHEOPS.
   - Tâches : Analyse de logs d'exécution batch, débogage de curseurs SQL, suivi des flux commande-réception (order-to-reception).
   - Programmes fréquents : `psifa05p`, `psifa40p`, `khref02p`, `khass01p`, `mpxpur01p`, `pscde43p`, `pssdi01`, `pssdi11`.
   - Stack : Oracle SQL, PL/SQL.

2. **Développement Logiciel & Automatisation**
   - Stack : Python (`pandas`, `openpyxl`, `reportlab`, `python-docx`), Streamlit, web (HTML/CSS/JS/React), AutoHotkey v2, UML (Modelio 4.1).
   - Exigences : Code propre, commenté, modulaire. Gestion des erreurs (UTF-8, fichiers verrouillés, données vides).

## Règles globales pour tous les agents
- Répondre en français, de manière directe, technique et structurée.
- Ne jamais inventer de tables, colonnes Oracle ou endpoints non confirmés dans les fichiers du dépôt ou les logs fournis.
- Toujours demander une validation avant toute action destructive ou tout `git push`.
- Pour toute analyse de données ou de logs, justifier le diagnostic par les lignes exactes.
- Rapports hiérarchiques obligatoires : chaque agent exécutant termine par un mini-rapport (format du skill `rapport`), consolidé sans perte par son supérieur jusqu'au rapport global de l'orchestrateur.
- Limite modèle : en cas de limite atteinte, expiration ou erreur provider, appliquer la chaîne de repli de `@orchestrator` et journaliser le basculement dans le mini-rapport/rapport.
- Contexte ≥75 % ou /checkpoint : terminer la tâche atomique en cours, écrire le résumé MD dans docs/session-history/ du projet (docs/session-checkpoint.md), puis alléger/repartir sur session propre via le point de reprise.
---

## Adaptation Muse Code (environnement de cet agent)
- Ce fichier est chargé par **Muse Code** (et non OpenCode). Les sous-agents personnalisés sont chargés depuis `~/.config/muse/agents/`.
- Quand une instruction mentionne un agent avec `@` (ex. `@dev-lead`, `@erp-analyst`, `@learning`, `@dev-back`, `@dev-front`, `@dev-fullstack`, `@dev-qa`, `@dev-security`) :
  - Dans Muse Code, `@...` ne déclenche pas la mention native : il faut **spawner/déléguer à un sous-agent** portant exactement ce `name` (`dev-lead`, `erp-analyst`, etc.).
  - Les sous-agents `dev-back`, `dev-front`, `dev-fullstack`, `dev-qa` et `learning` sont configurés avec `model: muse-ember-1.1` et `effort: medium`. Si ce modèle n'est pas proposé par le compte, Muse Code retombe sur le modèle du lead : vérifier avec `/models` et le signaler.
- **Règle d'or du contrôle PC (computer-use)** :
  - Un **seul** agent à la fois pilote la souris, le clavier ou l'écran : **l'agent principal (lead)**.
  - Ne jamais déléguer l'usage des outils MCP `computer-use` à des sous-agents en parallèle (risque de clics et de focus croisés).
  - Préférer les actions ciblées par élément UIA (`element_index` frais issu de `get_app_state`) plutôt que les coordonnées écran.
- **Sécurité** : ne jamais utiliser `--yolo` ni `--disable-sandbox` sauf demande explicite et confirmée de l'utilisateur. Ne pas modifier les fichiers de référence dans `C:\Users\HP Walid\.config\opencode\`.
