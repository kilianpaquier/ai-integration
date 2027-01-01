---
description: Regroupez des composants pour une meilleure intégration.
title: Plugin
weight: 20
---

Un plugin est un dépôt Git capable de partager d'un coup un ensemble de composants.

Les plugins sont généralement regroupés au sein de [marketplaces](/share/marketplace) pour être installés par les agent *runtimes*,
mais ils peuvent aussi être installés directement via l'[**Agent Package Manager**](/share/apm)
ou certains agent *runtimes* (comme [**goose**](https://goose-docs.ai/docs/guides/context-engineering/plugins/#install-a-plugin)).

## Structure

Un plugin est généralement identifié par un fichier `plugin.json` (peut varier selon l'agent *runtime*).
Son emplacement et son contenu (avec de légères variations) dépendent du (ou des) agent *runtime(s)* cible(s).

{{< tabs >}}

{{< tab name="Agent Plugins" >}}
- **Format** : [**Agent Plugins**](https://agent-plugins.org/specification)
- **Lu par** : **Antigravity**, **Codex** (1.0.0), **Copilot**, **Devin** (1.0.0), **Hermes Agent** (1.0.0), **Mistral Vibe** (1.0.0)
- **Variables d'environnement** :
  - `PLUGIN_ROOT` (répertoire du plugin)
  - `PLUGIN_DATA` (répertoire de données du plugin)

```tree
repository/
├── com.example.client/
│   ├── agents/
│   │   └── reviewer.agent.md
│   └── hooks/
│       └── hooks.json
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── hooks.json # depuis 1.1.0
├── mcp.json
└── plugin.json
```

Le répertoire `com.example.client` est une extension client.
Il contient des composants dans un format spécifique à l'agent *runtime* (hooks, serveurs MCP, agents, etc.).

- **Antigravity** : `com.google.antigravity/`
- **Codex** : `com.openai`, dans le champ `extensions` de `plugin.json`
- **Copilot** : `com.github.copilot/`
- **Mistral Vibe** : `ai.mistral.vibe/`
{{< /tab >}}

{{< tab name="Claude Code" >}}
- **Format** : [**Claude Code**](https://code.claude.com/docs/en/plugins-reference)
- **Aussi lu par** : **Codex** (partiellement), **Copilot** (partiellement), **Devin** (partiellement), **Mistral Vibe** (partiellement)
- **Variables d'environnement** :
  - `CLAUDE_PLUGIN_ROOT` (répertoire du plugin)
  - `CLAUDE_PLUGIN_DATA` (répertoire de données du plugin)
  - `CLAUDE_PROJECT_DIR` (répertoire de l'espace de travail)
  - `CLAUDE_PLUGIN_OPTION_<KEY>` (valeurs [`userConfig`](https://code.claude.com/docs/en/plugins-reference#user-configuration),
    compatible uniquement avec **Claude Code**)

```tree
repository/
├── .claude-plugin/
│   └── plugin.json
├── agents/
│   └── reviewer.md
├── commands/
│   └── special.md
├── hooks/
│   └── hooks.json
├── monitors/
│   └── monitors.json
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── .lsp.json
└── .mcp.json
```
{{< /tab >}}

{{< tab name="Copilot" >}}
- **Format** : [**Copilot**](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/plugins-creating)
- **Variables d'environnement** :
  - `PLUGIN_ROOT` (répertoire du plugin, aliasé en `COPILOT_PLUGIN_ROOT` et `CLAUDE_PLUGIN_ROOT`)
  - `PLUGIN_DATA` (répertoire de données du plugin, aliasé en `COPILOT_PLUGIN_DATA` et `CLAUDE_PLUGIN_DATA`)

```tree
repository/
├── com.github.copilot/
│   ├── agents/
│   │   └── reviewer.agent.md
│   ├── commands/
│   │   └── special.md
│   ├── hooks/
│   │   └── hooks.json
│   ├── rules/
│   └── lsp.json
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── mcp.json
└── plugin.json
```
{{< /tab >}}

{{< tab name="Mistral Vibe" >}}
- **Format** : [**Mistral Vibe**](https://docs.mistral.ai/vibe/code/cli/plugins)
- **Variables** (résolues dans `args`, `env` et `cwd` de `mcp.json`, mais pas dans `command`) :
  - `PLUGIN_ROOT` (répertoire du plugin)
  - `PLUGIN_DATA` (répertoire de données du plugin)

```tree
repository/
├── ai.mistral.vibe/
│   ├── agents/
│   │   └── reviewer.toml
│   ├── knowledge/
│   │   └── knowledge-name/
│   │       └── KNOWLEDGE.md
│   └── hooks.toml
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── connectors.json
├── libraries.json
├── mcp.json
└── plugin.json
```

Seul `plugin.json` est requis.
Sans l'extension `ai.mistral.vibe` dans le manifeste, **Mistral Vibe** ne charge que `skills/` et `mcp.json`.
{{< /tab >}}

{{< tab name="Antigravity" >}}
- **Format** : [**Antigravity**](https://antigravity.google/docs/build-plugins/)
- **Variables d'environnement** :
  - `PLUGIN_ROOT` (répertoire du plugin)
  - `PLUGIN_DATA` (répertoire de données du plugin)

```tree
repository/
├── agents/
│   └── reviewer.md
├── rules/
│   └── rule-name.md
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── hooks.json
├── mcp_config.json
└── plugin.json
```

Le manifeste est soit `plugin.json`, soit `.antigravity-plugin/plugin.json`, qui l'emporte lorsque les deux existent.
{{< /tab >}}

{{< tab name="Devin" >}}
- **Format** : [**Devin**](https://docs.devin.ai/cli/extensibility/plugins/overview)
- **Variables d'environnement** :
  - `PLUGIN_ROOT` (répertoire du plugin)
  - `PLUGIN_DATA` (répertoire de données du plugin)
  - `DEVIN_PROJECT_DIR` (répertoire de l'espace de travail)

```tree
repository/
├── .devin-plugin/
│   └── plugin.json
├── agents/
│   └── reviewer.md
├── rules/
│   └── rule-name.md
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── .mcp.json
├── AGENTS.md
└── hooks.json
```

Le manifeste liste `AGENTS.md` dans `rules` pour le charger, et d'autres fichiers de *hooks* dans `hooks`, où `exclusive` ignore ceux par défaut :

```json
{
    "name": "my-plugin",
    "hooks": { "paths": ["hooks/devin.json"], "exclusive": true },
    "rules": ["AGENTS.md", "rules"]
}
```
{{< /tab >}}

{{< tab name="Hermes Agent" >}}
- **Format** : [**Hermes Agent**](https://hermesagent.com/docs/developer-guide/plugins)

```tree
repository/
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── __init__.py
└── plugin.yaml
```

```python
# __init__.py
from hermes_sdk import HookContext, Plugin, ToolCall, tool

plugin = Plugin()
plugin.skill("my-skill", "skills/my-skill/SKILL.md")

@plugin.tool
def my_tool(ctx: ToolCall, text: str) -> str:
    """Describe the tool to the agent."""
    return text

@plugin.on(tool.before_call)
def my_hook(ctx: HookContext, event): ...

@plugin.command("my-command")
def my_command(ctx, raw_args): ...
```
{{< /tab >}}

{{< tab name="OpenCode" >}}
- **Format** : [**OpenCode**](https://opencode.ai/docs/build/plugins)

```tree
repository/
├── src/
│   ├── index.ts # partie serveur (outils, hooks, commandes, agents)
│   └── tui.tsx # partie interface terminal
└── package.json
```

Les plugins locaux sous `.opencode/plugins/` sont chargés automatiquement, les autres sont listés dans le tableau `plugins` de `opencode.json`.
{{< /tab >}}

{{< tab name="Pi" >}}
- **Format** : [**Pi**](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/packages.md)

```tree
repository/
├── extensions/
├── prompts/
├── skills/
│   └── skill-name/
│       └── SKILL.md
├── themes/
└── package.json
```

```json
{
    "name": "my-pi-package",
    "keywords": ["pi-package"]
}
```

Sans clé `pi` dans le `package.json`, **Pi** découvre les extensions, skills, prompts et thèmes depuis ces répertoires.
{{< /tab >}}

{{< /tabs >}}

## Limitations

- Les LSP sont définis dans `.lsp.json` pour **Claude Code** et `com.github.copilot/lsp.json` pour **Copilot**, car [leurs formats diffèrent](/components/lsp).
- Les règles en `.md` sont [ignorées par **Copilot CLI**](https://github.com/github/copilot-cli/issues/5440), dont la documentation ne précise pas le format à utiliser.
