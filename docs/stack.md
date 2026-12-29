# Référentiel des stacks et des propriétaires

Règle : **une stack = un agent propriétaire**. Les autres agents connaissent son existence (pour router et alerter) mais ne l'implémentent pas : ils le signalent dans leur synthèse finale pour réaffectation par `@dev-lead`.

| Stack | Technologies | Agent propriétaire |
|---|---|---|
| Backend Python | Python 3, pandas, openpyxl, reportlab, python-docx, API HTTP | `@dev-back` |
| Scripts système | PowerShell, AutoHotkey v2 | `@dev-back` |
| Bases de données (dev) | Oracle SQL / PL-SQL, modélisation de schéma | `@dev-back` |
| Frontend web | HTML5 / CSS3 / JS, React, Streamlit, accessibilité | `@dev-front` |
| Web & mobile fullstack | **Laravel (PHP)**, **Flutter (Dart)**, **WordPress (PHP)** | `@dev-fullstack` |
| Qualité | Tests unitaires, tests d'intégration, cas limites, exécution headless | `@dev-qa` |
| Sécurité | Audit applicatif en lecture seule | `@dev-security` |
| ERP GOLD / KHEOPS | Logs batch, curseurs, Oracle SQL / PL-SQL de production | `@erp-analyst` |
| Capitalisation | AGENTS.md, docs/, prompts des agents | `@learning` |

## Règles de routage
1. La demande contient Laravel, Flutter ou WordPress → `@dev-fullstack`, de bout en bout (pas d'éclatement back/front).
2. Backend Python / SQL ou UI web classique → `@dev-back` puis `@dev-front`.
3. Requête ou log sur la base ERP GOLD / KHEOPS → `@erp-analyst` (pas `@dev-back`).
4. Toute livraison passe par `@dev-security` et `@dev-qa` avant d'être considérée terminée.
5. En cas de stack non listée ici : ne rien inventer, le signaler à `@dev-lead` pour arbitrage.
