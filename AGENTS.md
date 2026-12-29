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

3. **Enseignement Supérieur (Université de Tlemcen)**
   - Rôle : Enseignant vacataire (travaux pratiques / TP).
   - Modules : Algorithmique et structure de données 1 & 2, Algorithmique et Analyse de Complexité, Génie Logiciel.

## Règles globales pour tous les agents
- Répondre en français, de manière directe, technique et structurée.
- Ne jamais inventer de tables, colonnes Oracle ou endpoints non confirmés dans les fichiers du dépôt ou les logs fournis.
- Toujours demander une validation avant toute action destructive ou tout `git push`.
- Pour toute analyse de données ou de logs, justifier le diagnostic par les lignes exactes.
- Rapports hiérarchiques obligatoires : chaque agent exécutant termine par un mini-rapport (format du skill `rapport`), consolidé sans perte par son supérieur jusqu'au rapport global de l'orchestrateur.
- Limite modèle : en cas de limite atteinte, expiration ou erreur provider, appliquer la chaîne de repli de `@orchestrator` et journaliser le basculement dans le mini-rapport/rapport.
- Contexte ≥75 % ou /checkpoint : terminer la tâche atomique en cours, écrire le résumé MD dans docs/session-history/ du projet (docs/session-checkpoint.md), puis alléger/repartir sur session propre via le point de reprise.
