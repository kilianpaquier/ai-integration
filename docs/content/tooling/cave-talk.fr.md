---
description: Réduisez les sorties verbeuses des agents (chat, docs, commits, revue de code) à l'essentiel.
title: Parler hommes des cavernes
---

Les agents ont tendance à écrire beaucoup, du contexte généré par les sous-agents aux requêtes/réponses MCP
en passant par les sorties affichées aux utilisateurs, ce qui augmente la consommation de tokens.

La stack [**caveman**](https://github.com/JuliusBrussee/caveman) contre cela en agissant à différents endroits
au sein des agent *runtimes*.

{{< tabs >}}

{{< tab name="Caveman" >}}
> [!note]
> L'installateur d'origine configure les *hooks* de plusieurs agent *runtimes* (par exemple **Claude Code**, **Codex**, **Copilot CLI**),
> tandis qu'un [plugin miroir](/interoperability/ai-integration/cave-talk) les apporte de façon standard, via le système de plugins de chaque agent *runtime*.

- **Upstream** : <https://github.com/JuliusBrussee/caveman>
- **Description** : une suite de *skills* pour des sorties compressées, principalement pour la sortie du chat, la documentation,
les commits, la revue de code, ainsi que des *hooks* pour activer automatiquement le mode de sortie homme des cavernes.

```sh
claude plugin marketplace add kilianpaquier/ai-integration
claude plugin install cave-talk@one-for-all
```

```sh
apm marketplace add kilianpaquier/ai-integration
apm install cave-talk@one-for-all -g
```

```sh
apm install kilianpaquier/ai-integration/plugins/cave-talk -g
```

```sh
npx skills add kilianpaquier/ai-integration
```
{{< /tab >}}

{{< tab name="Caveman Code" >}}
> [!note]
> Comme ce n'est pas un composant partageable ou pluggable aux agent *runtimes* grand public,
> cette documentation n'entrera pas dans les détails à son sujet.

- **Upstream** : <https://github.com/JuliusBrussee/caveman-code>
- **Description** : un agent *runtime* complet à utiliser à la place de **Claude Code**, **Copilot**, etc.,
  incluant toute la stack **caveman**, et utilisant les abonnements pour se connecter aux LLMs.
{{< /tab >}}

{{< tab name="Caveman Shrink" >}}
> [!note]
> Comme l'intégration peut être complexe dans des environnements multi-serveurs MCP, cette documentation n'entrera pas dans les détails à son sujet.

- **Upstream** : <https://github.com/JuliusBrussee/caveman/tree/main/src/mcp-servers/caveman-shrink>
- **Description** : un serveur proxy MCP pour raccourcir les descriptions des outils, *prompts* et ressources que listent les serveurs MCP.
{{< /tab >}}

{{< /tabs >}}
