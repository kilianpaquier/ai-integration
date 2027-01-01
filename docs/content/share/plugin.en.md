---
description: Group components together for a better integration.
title: Plugin
weight: 20
---

A plugin is a Git repository capable of sharing at once a bundle of components.

Plugins are usually bundled within [marketplaces](/share/marketplace) to be installed by agent runtimes,
but they can also be installed directly through the [**Agent Package Manager**](/share/apm)
or some agent runtimes (like [**goose**](https://goose-docs.ai/docs/guides/context-engineering/plugins/#install-a-plugin)).

## Structure

A plugin is commonly (may change depending on the agent runtime) identified by a `plugin.json` file.
Its place and content (with small variations) depend on the target agent runtime(s).

{{< tabs >}}

{{< tab name="Agent Plugins" >}}
- **Format**: [**Agent Plugins**](https://agent-plugins.org/specification)
- **Read by**: **Antigravity**, **Codex** (1.0.0), **Copilot**, **Devin** (1.0.0), **Hermes Agent** (1.0.0), **Mistral Vibe** (1.0.0)
- **Environment variables**:
  - `PLUGIN_ROOT` (plugin directory)
  - `PLUGIN_DATA` (plugin data directory)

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
├── hooks.json # since 1.1.0
├── mcp.json
└── plugin.json
```

The `com.example.client` directory is a client extension.
It contains components in an agent-runtime-specific format (hooks, MCP servers, agents, etc.).

- **Antigravity**: `com.google.antigravity/`
- **Codex**: `com.openai`, in the `extensions` field of `plugin.json`
- **Copilot**: `com.github.copilot/`
- **Mistral Vibe**: `ai.mistral.vibe/`
{{< /tab >}}

{{< tab name="Claude Code" >}}
- **Format**: [**Claude Code**](https://code.claude.com/docs/en/plugins-reference)
- **Also read by**: **Codex** (partial), **Copilot** (partial), **Devin** (partial), **Mistral Vibe** (partial)
- **Environment variables**:
  - `CLAUDE_PLUGIN_ROOT` (plugin directory)
  - `CLAUDE_PLUGIN_DATA` (plugin data directory)
  - `CLAUDE_PROJECT_DIR` (workspace directory)
  - `CLAUDE_PLUGIN_OPTION_<KEY>` ([`userConfig`](https://code.claude.com/docs/en/plugins-reference#user-configuration) values,
    compatible with **Claude Code** only)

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
- **Format**: [**Copilot**](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/plugins-creating)
- **Environment variables**:
  - `PLUGIN_ROOT` (plugin directory, aliased as `COPILOT_PLUGIN_ROOT` and `CLAUDE_PLUGIN_ROOT`)
  - `PLUGIN_DATA` (plugin data directory, aliased as `COPILOT_PLUGIN_DATA` and `CLAUDE_PLUGIN_DATA`)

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
- **Format**: [**Mistral Vibe**](https://docs.mistral.ai/vibe/code/cli/plugins)
- **Variables** (expanded in the `args`, `env` and `cwd` of `mcp.json`, not in `command`):
  - `PLUGIN_ROOT` (plugin directory)
  - `PLUGIN_DATA` (plugin data directory)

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

Only `plugin.json` is required.
Without the `ai.mistral.vibe` extension in the manifest, **Mistral Vibe** loads only `skills/` and `mcp.json`.
{{< /tab >}}

{{< tab name="Antigravity" >}}
- **Format**: [**Antigravity**](https://antigravity.google/docs/build-plugins/)
- **Environment variables**:
  - `PLUGIN_ROOT` (plugin directory)
  - `PLUGIN_DATA` (plugin data directory)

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

The manifest is either `plugin.json` or `.antigravity-plugin/plugin.json`, which wins when both exist.
{{< /tab >}}

{{< tab name="Devin" >}}
- **Format**: [**Devin**](https://docs.devin.ai/cli/extensibility/plugins/overview)
- **Environment variables**:
  - `PLUGIN_ROOT` (plugin directory)
  - `PLUGIN_DATA` (plugin data directory)
  - `DEVIN_PROJECT_DIR` (workspace directory)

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

The manifest lists `AGENTS.md` in `rules` to load it, and other hook files in `hooks`, where `exclusive` skips the default ones:

```json
{
    "name": "my-plugin",
    "hooks": { "paths": ["hooks/devin.json"], "exclusive": true },
    "rules": ["AGENTS.md", "rules"]
}
```
{{< /tab >}}

{{< tab name="Hermes Agent" >}}
- **Format**: [**Hermes Agent**](https://hermesagent.com/docs/developer-guide/plugins)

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
- **Format**: [**OpenCode**](https://opencode.ai/docs/build/plugins)

```tree
repository/
├── src/
│   ├── index.ts # server part (tools, hooks, commands, agents)
│   └── tui.tsx # terminal UI part
└── package.json
```

Local plugins under `.opencode/plugins/` load automatically, others are listed in the `plugins` array of `opencode.json`.
{{< /tab >}}

{{< tab name="Pi" >}}
- **Format**: [**Pi**](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/packages.md)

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

Without a `pi` key in `package.json`, **Pi** discovers extensions, skills, prompts and themes from these directories.
{{< /tab >}}

{{< /tabs >}}

## Limitations

- LSPs are defined in `.lsp.json` for **Claude Code** and `com.github.copilot/lsp.json` for **Copilot**, since [their formats differ](/components/lsp).
- Rules in `.md` files are [ignored by **Copilot CLI**](https://github.com/github/copilot-cli/issues/5440), whose docs don't say which format to use.
