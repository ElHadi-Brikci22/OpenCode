# Repli modèle — chaîne de repli et mécanique de relance

## Objet
Définir quoi faire quand un appel/lancement d'agent échoue pour limite atteinte, expiration ou erreur provider : relancer la même tâche sur le modèle suivant, sans abandon silencieux, avec traçabilité complète des basculements.

## Chaîne de repli modèle (source unique)
Ordre de **préférence configurable** — pas un classement benchmark officiel. Source unique : la section « Chaîne de repli modèle » dans `orchestrator.md` (formats OpenCode et Muse). Les autres agents n'y renvoient que par renvoi (« voir la chaîne dans @orchestrator ») sans recopier la liste. Pour réordonner : modifier uniquement cette section dans `orchestrator.md` (les deux formats), puis recopier les copies globales. Chaque id doit exister dans la sortie de `opencode models` — ne jamais inventer d'id.

1. opencode/muse-ember-1.1-free
2. opencode/deepseek-v4.1-flash-free
3. opencode/mimo-v2.6-flash-free
4. opencode/nemotron-3.5-super-vl-free
5. opencode/big-pickle
6. opencode/flint-v1.1-free
7. opencode/hy4-flash-free
8. opencode/iceman-free
9. opencode/nemotron-3.5-lightning-free

## Mécanique de relance
- Échec d'appel/lancement d'un subagent pour limite atteinte, expiration ou erreur provider → relancer la **même tâche** sur le modèle suivant de la chaîne, en transmettant le point de reprise et le mini-rapport partiel éventuel.
- Jamais abandonner sans avoir épuisé la chaîne ou journalisé le blocage (raison, modèles essayés).
- Le supérieur fait foi : l'orchestrateur (pour N1) et dev-lead (pour N2) enregistrent le modèle réellement utilisé à chaque tentative — ce n'est pas l'auto-déclaration du subagent.
- Agent primaire coupé en pleine génération : à la reprise, 1er réflexe = lire le point de reprise / brouillon de rapport de la session, continuer sur le modèle suivant disponible, et journaliser rétrospectivement (« heure exacte inconnue, détecté à la reprise » si applicable).
- Agents OpenCode : héritage du modèle de session (aucun champ `model` ajouté en frontmatter ; `mode`/`steps` existants préservés). Agents Muse : frontmatter existant (`model`/`effort`) inchangé — NE TOUCHE JAMAIS au frontmatter Muse.
- Traçabilité : ligne « Changement de modèle » obligatoire dans tout mini-rapport et tout rapport consolidé. Le rapport global de l'orchestrateur comporte une section « Basculements de modèle » : tableau Heure | Agent | De → Vers | Raison (limite atteinte/expiration/erreur) | Impact (reprise depuis…) ; même sans basculement, écrire « Aucun basculement ».

## Conclusion plugin (recherche bornée A.1) — pas de bascule native en pleine génération
Recherche effectuée sur la documentation officielle OpenCode V2 :
- https://opencode.ai/docs/llms.txt consulté (index V2, sections Build → Plugins listées).
- https://opencode.ai/docs/build/plugins consulté : 0 occurrence de « session.error », « retry » et « model » dans le texte de la page d'overview.
- https://opencode.ai/docs/build/plugins/server/ consulté : un hook « retry » existe (`ctx.session.hook("retry", …)`), mais son type `SessionRetryHook` expose `model` en **readonly** et une décision limitée à `{retry: false}` ou `{retry: true, delay}` — aucun champ pour changer de modèle/provider. La doc précise : « It does not expose how OpenCode internally performs the next attempt » et le plafond d'attempts intégré reste une limite dure. Les hooks « model requests » (`context`, `compaction`, `generate`, `title`) modifient system/messages/tools/options uniquement, avec `model` readonly. `ctx.event.subscribe` existe, mais aucun type « session.error » n'est documenté (les types inconnus sont ignorés avec un avertissement).
- https://opencode.ai/config.json vérifié : 0 occurrence de « fallback » — aucun champ natif de repli modèle dans la configuration.

Conclusion réelle : il n'existe pas de hook fiable permettant de réessayer automatiquement avec un autre modèle en pleine génération sur erreur session/provider. Un plugin fondé sur un re-prompt après événement supposé exposerait à des boucles de retry, une détection limite ambiguë et aucune garantie de reprise sémantique (le point de reprise est propre à chaque tâche d'agent). **Aucun plugin implémenté.** La reprise est donc pilotée par l'orchestrateur/dev-lead selon la mécanique ci-dessus : pas de bascule native en pleine génération.

## Garanties et non-garanties
Garanties (procédure) :
- Relance systématique de la même tâche sur le modèle suivant, avec transmission du point de reprise.
- Journalisation obligatoire de chaque basculement (mini-rapports + section dédiée du rapport global).
- Épuisement de la chaîne avant tout abandon, ou blocage journalisé.

Non-garanties :
- Aucune bascule automatique en pleine génération (pas de champ natif, pas de plugin déployé).
- Aucune reprise mot pour mot d'une génération interrompue : la reprise se fait depuis le point de reprise transmis au modèle suivant.
- La chaîne est un ordre de préférence configurable, pas une promesse de disponibilité ni de classement de qualité.
