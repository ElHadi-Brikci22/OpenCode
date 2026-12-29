---
description: Checkpoint contexte (75%) — terminer la tâche en cours, écrire le résumé de session MD dans docs/session-history/ et préparer la reprise allégée
agent: orchestrator
subagent: false
---

# /checkpoint — Checkpoint contexte (75 %)

> Procédure canonique : `docs/session-checkpoint.md` — relire ce fichier en premier et appliquer sa procédure complète (étapes 1 à 5), sans en omettre aucune étape.

Arguments éventuels : $ARGUMENTS

Si les arguments ci-dessus sont vides, déduire un slug court de l'objectif de la session. Si un slug est fourni, l'utiliser tel quel pour le nom du fichier d'historique.

## Rappels obligatoires

- **Finition atomique seule** : terminer uniquement la tâche atomique en cours. Aucun nouveau lot, aucun nouveau lancement de sous-agent, sauf finition indispensable. Si la tâche atomique ne tient pas dans la marge restante, s'arrêter au prochain point d'arrêt sûr et le décrire exactement dans le résumé : fichiers modifiés non commités (chemins exacts), commande ou action interrompue, état atteint.
- **Collecte des mini-rapports** : collecter les mini-rapports de tous les agents actifs, y compris les mini-rapports partiels des agents interrompus, selon le schéma du skill `rapport` (Tâche / Modèle utilisé / Changement de modèle / Fichiers / Actions réalisées / Vérifications / Échecs et points ouverts / Risques / Point de reprise). Aucun mini-rapport ne doit être perdu : les consolider sans perte.
- **Écriture du résumé** : écrire un nouveau fichier daté `docs/session-history/AAAA-MM-JJ-HHMM-<slug>.md` dans le projet courant (créer le dossier `docs/session-history/` s'il est absent). Nouveau fichier à chaque checkpoint, jamais d'écrasement d'un fichier d'historique existant (append-only). Le fichier contient les 8 sections obligatoires, dans cet ordre : Méta, Objectif de la session, Discussions & décisions, Actions réalisées, État git, Points ouverts & risques, Point de reprise, Prompt de reprise. S'appuyer sur le squelette `docs/session-history/TEMPLATE.md` s'il existe.
- **Sécurité** : jamais aucune valeur de secret dans le fichier — noms de variables uniquement (par exemple `GOOGLE_API_KEY`), jamais les valeurs.
- **Allègement / réinitialisation** : par préférence, créer une nouvelle session propre intitulée « Reprise — <slug> », dont le premier message est le prompt de reprise du résumé ; l'ancienne session est conservée intacte comme historique, jamais supprimée sans validation explicite. À défaut, compaction manuelle dans la même session ; le fichier MD reste alors l'ancre persistante.
- **Journalisation** : journaliser la section « Checkpoint » dans le rapport global.

## Exécution

1. Relire `docs/session-checkpoint.md` et appliquer ses étapes 1 à 5 dans l'ordre.
2. Terminer la finition atomique en cours (ou s'arrêter au point sûr décrit exactement).
3. Collecter tous les mini-rapports, partiels inclus.
4. Écrire le fichier daté `docs/session-history/AAAA-MM-JJ-HHMM-<slug>.md` avec les 8 sections obligatoires, sans aucune valeur de secret.
5. Préparer la reprise allégée (nouvelle session « Reprise — <slug> » en premier choix, compaction manuelle à défaut) et journaliser la section « Checkpoint » dans le rapport global.
