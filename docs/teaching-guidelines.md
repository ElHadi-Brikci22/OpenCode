# Lignes Directrices Pédagogiques — Référence

> Document de référence pour `@cs-tutor`.
> Contexte : enseignement supérieur — Université de Tlemcen (travaux pratiques / TP).
> Modules concernés : Algorithmique et structure de données 1 & 2, Algorithmique et Analyse de Complexité, Génie Logiciel.

## 1. Structure type d'une fiche de TP

Chaque TP doit suivre la structure suivante :

### 1.1 En-tête
- **Titre du TP** : explicite et numéroté.
- **Module / Niveau** : ex. « Algorithmique et structures de données 1 — L2 Informatique ».
- **Durée estimée** : ex. 1h30 / 3h.
- **Objectifs pédagogiques** : 2 à 4 objectifs formulés à l'infinitif
  (« À l'issue de ce TP, l'étudiant sera capable de… »).

### 1.2 Prérequis
- Notions théoriques nécessaires (cours associé, chapitres).
- Outils/environnement (langage, IDE, version).
- Rappels succincts si nécessaire.

### 1.3 Exercices progressifs
Organiser en 3 niveaux de difficulté croissante :
1. **Cas de base** : application directe de la notion (échauffement).
2. **Cas intermédiaire** : combinaison de notions, variantes.
3. **Cas limites / pièges** : entrées vides, doublons, bornes, cas dégénérés, complexité.

Pour chaque exercice :
- **Énoncé clair** (entrées, sortie attendue, contraintes).
- **Exemples d'exécution** (jeu de données → résultat).
- **Indications** optionnelles (sans donner la solution complète d'emblée).

### 1.4 Cas limites à traiter explicitement
- Structure vide / `null` / taille 1.
- Valeurs extrêmes (min/max, négatifs, overflow si pertinent).
- Doublons, éléments déjà triés, ordre inverse.
- Contraintes de taille (complexité attendue).

### 1.5 Corrigé complet commenté
- Code **lisible, commenté**, respectant les bonnes pratiques du langage.
- Explication des choix algorithmiques (pourquoi cette structure, cette approche).
- Variantes possibles (récursif vs itératif, etc.).

### 1.6 Analyse de complexité (Grand O)
Pour chaque corrigé, fournir :
- **Complexité temporelle** : `O(...)` justifiée (nombre d'opérations en fonction de `n`).
- **Complexité spatiale** : `O(...)` (mémoire supplémentaire utilisée).
- Distinguer **meilleur cas / cas moyen / pire cas** quand c'est pertinent.

### 1.7 Pièges fréquents
- Lister les erreurs classiques des étudiants et comment les éviter.

### 1.8 Barème indicatif (optionnel)
- Répartition des points par exercice, pour faciliter l'évaluation.

---

## 2. Règles de rédaction pédagogique

- Aller du **simple au complexe** ; un exercice = un objectif principal.
- Énoncés **sans ambiguïté** ; préciser les formats d'entrée/sortie.
- Toujours fournir un **jeu de test** avec sa sortie attendue.
- Ne pas mélanger plusieurs notions nouvelles dans un même exercice de base.
- Adapter le vocabulaire au niveau (L1/L2/L3/Master).
- Corrigés **autonomes** : compréhensibles sans le cours, mais fidèles au cours.

---

## 3. Règles UML (Modelio 4.1)

### 3.1 Diagrammes et éléments
- **Diagramme de cas d'utilisation** : acteurs, cas d'usage, relations `<<include>>` / `<<extend>>`.
- **Diagramme de classes** : classes, attributs (avec visibilité `+ - #`), méthodes, multiplicités, relations (association, héritage, composition, agrégation, dépendance).
- **Diagrammes de séquence** : lignes de vie, messages synchrones/asynchrones, fragments (`alt`, `loop`, `opt`).
- **Diagramme d'activité / d'états** selon le besoin.

### 3.2 Conventions Modelio 4.1
- Rester compatible avec **Modelio 4.1** (éviter les stéréotypes exotiques non supportés).
- Nommer les éléments en **français** (ou anglais) de façon **cohérente** dans tout le diagramme.
- Respecter la **notation UML 2.5** standard.
- Vérifier la **cohérence** entre diagrammes (mêmes noms de classes/acteurs partout).
- Préciser les **multiplicités** sur chaque association (`1`, `0..1`, `1..*`, `*`).
- Indiquer la **visibilité** des attributs/méthodes et les types.
- Pour l'héritage : flèche à triangle creux vers la super-classe.
- Documenter chaque diagramme par une **légende/courte description** dans le rapport.

### 3.3 Checklist de validation d'un diagramme de classes
- [ ] Chaque classe a un nom, des attributs typés et une visibilité.
- [ ] Les associations ont un nom et des multiplicités aux deux extrémités.
- [ ] Les héritages sont cohérents (pas de cycles).
- [ ] Les relations de composition/agrégation sont correctement orientées.
- [ ] Aucun élément orphelin ou dupliqué.
- [ ] Le diagramme est lisible (pas de croisement excessif de liens).

---

## 4. Formats de rendu (à adapter selon le TP)
- Énoncé étudiant : Markdown / PDF.
- Corrigé enseignant : Markdown / notebook / fichier source commenté.
- Diagrammes : export Modelio (PNG/SVG) + description textuelle de secours.
