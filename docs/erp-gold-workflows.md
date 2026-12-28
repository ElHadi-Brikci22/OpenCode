# Workflows ERP GOLD / KHEOPS — Référence

> Document de référence pour `@erp-analyst`. À compléter et enrichir au fil des analyses réelles.
> **Règle** : ne jamais inventer de tables, colonnes ou programmes non confirmés par les logs, le dépôt ou l'environnement client.

## 1. Cartographie des programmes

| Programme | Domaine / Rôle | Entrées principales | Tables / Vues (à confirmer) | Flux concerné | Notes |
|---|---|---|---|---|---|
| `psifa05p` | Interface / traitement batch (à préciser) | _à compléter_ | _à confirmer_ | Order-to-reception | _à compléter_ |
| `psifa40p` | Interface / traitement batch (à préciser) | _à compléter_ | _à confirmer_ | Order-to-reception | _à compléter_ |
| `khref02p` | Traitement batch (à préciser) | _à compléter_ | _à confirmer_ | _à préciser_ | _à compléter_ |
| `khass01p` | Traitement batch (à préciser) | _à compléter_ | _à confirmer_ | _à préciser_ | _à compléter_ |
| `mpxpur01p` | Traitement batch (à préciser) | _à compléter_ | _à confirmer_ | _à préciser_ | _à compléter_ |
| `pscde43p` | Traitement batch (à préciser) | _à compléter_ | _à confirmer_ | Order-to-reception | _à compléter_ |
| `pssdi01` | Traitement batch (à préciser) | _à compléter_ | _à confirmer_ | _à préciser_ | _à compléter_ |
| `pssdi11` | Traitement batch (à préciser) | _à compléter_ | _à confirmer_ | _à préciser_ | _à compléter_ |

### Flux commande-réception (order-to-reception)
Décrire ici le chaînage réel des programmes (ordre d'exécution, dépendances, points de reprise) :
1. _à compléter_
2. _à compléter_
3. _à compléter_

---

## 2. Requêtes `SELECT` de diagnostic fréquentes

> Ps : toutes les requêtes ci-dessous sont des **gabarits à adapter**. Remplacer `&SCHEMA`, `&TABLE` et les colonnes par les noms confirmés dans l'environnement.
> Toujours commencer par une requête `SELECT` de lecture avant toute `UPDATE`/`DELETE`.

### 2.1 Vérifier les sessions et exécutions batch
```sql
-- À adapter : identifier les sessions actives d'un programme batch
SELECT sid, serial#, username, program, status, sql_id, event, logon_time
FROM   v$session
WHERE  username = UPPER('&SCHEMA')
  AND  program LIKE '%&PROGRAMME%'
ORDER BY logon_time DESC;
```

### 2.2 Détecter un verrou bloquant (lock)
```sql
-- Blocages : sessions bloquées et sessions bloquantes
SELECT b.sid AS blocked_sid,
       b.username AS blocked_user,
       b.event AS waiting_on,
       w.sid AS blocking_sid,
       w.username AS blocking_user,
       w.serial# AS blocking_serial
FROM   v$session b
JOIN   v$session w ON b.blocking_session = w.sid
WHERE  b.blocking_session IS NOT NULL;
```

### 2.3 Retrouver le SQL d'une session en cours
```sql
SELECT s.sid, s.sql_id, q.sql_text
FROM   v$session s
JOIN   v$sql q ON s.sql_id = q.sql_id
WHERE  s.username = UPPER('&SCHEMA')
  AND  s.status = 'ACTIVE';
```

### 2.4 Contrôler un curseur / un traitement bloqué
```sql
-- Remplacer <TABLE> et <COLONNE_STATUT> par des noms confirmés
SELECT COUNT(*)
FROM   &SCHEMA.<TABLE>
WHERE  <COLONNE_STATUT> = '&VALEUR_ATTENDUE';
```

### 2.5 Rechercher les erreurs récentes dans les logs applicatifs
```sql
-- Adapter à la table de logs réelle du client (nom à confirmer)
SELECT *
FROM   &SCHEMA.<TABLE_LOG>
WHERE  TRUNC(date_log) = TRUNC(SYSDATE)
  AND  niveau IN ('ERROR', 'FATAL')
ORDER BY date_log DESC;
```

---

## 3. Erreurs batch connues et résolutions

| Date | Programme | Message / Code erreur exact | Cause racine | Requête/action de résolution | Statut |
|---|---|---|---|---|---|
| _à compléter_ | `psifa05p` | _coller la ligne exacte du log_ | _à compléter_ | _à compléter_ | Ouvert / Résolu |
| _à compléter_ | `khref02p` | _coller la ligne exacte du log_ | _à compléter_ | _à compléter_ | Ouvert / Résolu |

### Méthode d'analyse d'un log batch
1. Repérer la **première ligne d'erreur** (code + timestamp + programme).
2. Justifier le diagnostic en citant **les lignes exactes** du log.
3. Isoler la cause : code erreur / curseur / données / paramétrage.
4. Proposer une requête `SELECT` de confirmation avant toute correction.
5. Toute requête de modification (`UPDATE`/`DELETE`) doit être **validée par l'utilisateur** avant exécution.

---

## 4. Bonnes pratiques PL/SQL / SQL (Oracle)

- Toujours qualifier les objets par leur schéma (`&SCHEMA.<TABLE>`).
- Limiter les `SELECT *` en production ; lister les colonnes utiles.
- Tester les curseurs sur un échantillon (`ROWNUM <= 100` / `FETCH FIRST 100 ROWS ONLY`) avant un traitement complet.
- Journaliser les erreurs avec le `SQLCODE` et le `SQLERRM` exacts.
- Ne jamais exécuter de `COMMIT` implicite non maîtrisé dans un script de correction.
- Vérifier l'impact d'un `UPDATE`/`DELETE` avec un `SELECT COUNT(*)` préalable utilisant la même clause `WHERE`.

---

## 5. À compléter / TODO
- [ ] Renseigner la cartographie complète des 8 programmes.
- [ ] Documenter le chaînage exact order-to-reception.
- [ ] Ajouter les tables/vues confirmées et leurs colonnes clés.
- [ ] Capitaliser les erreurs batch rencontrées (avec `@learning`).
