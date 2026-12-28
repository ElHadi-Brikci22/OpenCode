# Standards de Développement — Référence

> Document de référence pour `@dev-lead`, `@dev-back`, `@dev-front`, `@dev-security` et `@dev-qa`.

## 1. Conventions Python

- **Version** : Python 3.10+ (à adapter selon le projet).
- **Style** : PEP 8, nommage `snake_case` (fonctions/variables), `PascalCase` (classes), `UPPER_CASE` (constantes).
- **Typage** : annotations de type obligatoires sur les fonctions publiques.
- **Docstrings** : format court (résumé, paramètres, retour, exceptions).
- **Modules** : un module = une responsabilité ; fonctions courtes et testables.
- **Imports** : triés (stdlib, tiers, locaux), pas d'import `*`.
- **Chemins** : utiliser `pathlib.Path` plutôt que la concaténation de chaînes.
- **Encodage** : toujours lire/écrire en `encoding="utf-8"` explicite.

### Exemple de fonction robuste
```python
from pathlib import Path


def lire_csv(chemin: Path) -> list[dict[str, str]]:
    """Lit un CSV UTF-8 et retourne une liste de lignes (dict)."""
    if not chemin.exists():
        raise FileNotFoundError(f"Fichier introuvable : {chemin}")
    try:
        with chemin.open("r", encoding="utf-8-sig", newline="") as f:
            import csv

            return list(csv.DictReader(f))
    except PermissionError as exc:
        raise PermissionError(f"Fichier verrouillé : {chemin}") from exc
```

## 2. Conventions Streamlit

- Structure : `app.py` (point d'entrée) + dossier `pages/` ou modules `ui/`.
- **Séparer la logique métier de l'UI** : les fonctions de calcul/data dans `services/` ou `core/`, jamais directement dans les callbacks UI.
- Utiliser `st.cache_data` pour les chargements coûteux (lecture CSV/Excel, requêtes).
- Toujours gérer les états : **chargement** (`st.spinner`), **erreur** (`st.error`), **vide** (`st.info`).
- Valider les entrées utilisateur (`st.form`, types, bornes).
- Éviter de stocker des données sensibles dans `st.session_state` en clair.

## 3. Structure de projet type

```text
mon-projet/
├── app.py                  # Point d'entrée Streamlit (si UI)
├── pyproject.toml          # Dépendances / config outils
├── README.md
├── .env.example            # Variables d'env (jamais de secrets réels)
├── src/
│   ├── __init__.py
│   ├── core/               # Logique métier pure (testable)
│   │   ├── __init__.py
│   │   └── calculs.py
│   ├── services/           # Accès données, API, DB
│   │   ├── __init__.py
│   │   └── repository.py
│   └── ui/                 # Composants d'interface
│       ├── __init__.py
│       └── composants.py
├── tests/
│   ├── __init__.py
│   ├── test_calculs.py
│   └── test_repository.py
└── docs/
```

## 4. Gestion des exceptions

- **Ne jamais avaler une exception silencieusement** (`except: pass` interdit).
- Attraper les exceptions **spécifiques** (`FileNotFoundError`, `PermissionError`, `ValueError`, `UnicodeDecodeError`...).
- Cas à gérer systématiquement :
  - **Encodage** : `UnicodeDecodeError` → lire avec `utf-8-sig`, signaler le fichier fautif.
  - **Fichier verrouillé** (Excel/CSV ouvert ailleurs) → `PermissionError`, message actionnable.
  - **Données vides** → retourner une structure vide ou lever une erreur métier explicite, jamais un plantage opaque.
- Journaliser avec le module `logging` (pas de `print` en production).
- Remonter un message clair à l'utilisateur, sans exposer de secrets ni de stack trace brute en UI.

## 5. Conventions Git

- **Branches** : `main` (stable), `feature/<sujet>`, `fix/<sujet>`, `docs/<sujet>`.
- **Commits** : format *Conventional Commits* — `type(scope): description`
  - Types : `feat`, `fix`, `docs`, `test`, `refactor`, `chore`, `style`.
  - Exemple : `feat(backend): ajout de l'endpoint /export`.
- **Un commit = un changement cohérent** ; message à l'impératif, en français ou anglais (rester cohérent dans le dépôt).
- **Jamais de `git push` automatique** : validation manuelle obligatoire (voir `AGENTS.md`).
- **Jamais de secret** dans le dépôt (`.env` ignoré via `.gitignore`).
- Avant commit : lancer les tests et vérifier le diff (`git diff --staged`).

## 6. Contrat d'interface Backend ↔ Frontend (API/JSON)

> `@dev-lead` **fige ce contrat avant** de déléguer à `@dev-back` puis `@dev-front`.
> Backend et Frontend doivent recevoir **exactement le même contrat**.

### 6.1 Format du contrat (à copier dans la tâche de délégation)
```markdown
## Contrat d'interface — <nom de la fonctionnalité>

### Endpoints
| Méthode | Chemin | Description | Auth |
|---|---|---|---|
| GET | /api/<ressource> | Liste les éléments | Oui/Non |
| POST | /api/<ressource> | Crée un élément | Oui/Non |

### Schémas JSON
// Requête POST /api/<ressource>
{
  "champ1": "string (obligatoire)",
  "champ2": 0
}

// Réponse 200
{
  "id": "string",
  "champ1": "string",
  "champ2": 0
}

// Réponse erreur (400 / 404 / 500)
{
  "erreur": "string",
  "code": "string"
}
```

### 6.2 Règles du contrat
- **Champs nommés explicites**, types précis, obligatoires/optionnels indiqués.
- **Codes HTTP** documentés (200, 201, 400, 401, 403, 404, 409, 500).
- **Format d'erreur uniforme** : `{ "erreur": "...", "code": "..." }`.
- **Validation des entrées** côté backend (le frontend ne fait qu'une validation d'ergonomie).
- Toute évolution du contrat doit être **répercutée des deux côtés** et signalée dans le rapport final.

## 7. Tests (rappel `@dev-qa`)

- Framework : `pytest` (Python), `vitest`/`jest` (JS/React) — selon le projet.
- Couvrir : **cas nominal**, **cas d'erreur**, **cas limites** (vide, null, valeurs extrêmes, encodage).
- Ne jamais déclarer un test « passé » sans l'avoir réellement exécuté et sans en rapporter la sortie exacte.
