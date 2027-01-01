# codegraph

Pre-indexed code knowledge graph, auto syncs on code changes, fewer tokens, fewer tool calls, 100% local.

<!-- BEGIN_AII_DOCS -->

## MCP server

This plugin registers the [codegraph](https://github.com/colbymchenry/codegraph) server with direct binary call `codegraph serve --mcp`.

It indexes a repository into a knowledge graph and exposes tools to explore related symbols,
read one symbol with its callers and callees, and measure the impact of a change.

## Hooks

| Event                             | Output                                                           | Agent Runtimes                                  |
| --------------------------------- | ---------------------------------------------------------------- | ----------------------------------------------- |
| `PreToolUse`, before grep or glob | a reminder to use the `codegraph-mcp` skill                      | Claude Code                                     |
| `PostToolUse`, after grep or glob | the same, where `PreToolUse` carries no context back             | Copilot, Devin                                  |
| `SessionStart`                    | whether the repo is indexed, and to search the graph before grep | Antigravity, Claude Code, Codex, Copilot, Devin |
| `SubagentStart`                   | the same, for every subagent spawned                             | Claude Code, Codex, Copilot                     |

## Skills

| Skill           | Description                                                                                                                                                       |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `codegraph-mcp` | Activated on structural code questions to explore related symbols, call paths and blast radius through the `codegraph_explore` MCP tool rather than a blind grep. |
| `codegraph-cli` | Fallback for querying the knowledge graph through the `codegraph` CLI when the codegraph MCP is unavailable or blocked.                                           |

## Installation

> [!warning]
> The `codegraph` binary and Nodejs are needed in `PATH` environment variable to work,
> see [the installation methods](https://ai.kilianpaquier.dev/tooling/code-indexing).
>
> On [**Codex**](https://learn.chatgpt.com/docs/hooks) 0.175.0 or later, use the native plugin and approve its hooks with `/hooks` after each install or update.

**Native plugin (recommended)**:
```sh
my-agent plugin install codegraph@one-for-all
```

**APM package**:
```sh
apm install kilianpaquier/ai-integration/plugins/codegraph -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/ai-integration
apm install codegraph@one-for-all -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/ai-integration
my-agent --plugin-dir ai-integration/plugins/codegraph # load the plugin for a given session
apm install "$(pwd)/ai-integration/plugins/codegraph" -g # install the plugin on a machine based on local changes
```

<!-- END_AII_DOCS -->

## Compatibility table

| Agent Runtime   | Manifest                          | MCP configuration | Hook configuration                    |
| --------------- | --------------------------------- | ----------------- | ------------------------------------- |
| **APM**         | `apm.yml`                         | `apm.yml`         | `.apm/hooks/hooks.json`               |
| **Antigravity** | `.antigravity-plugin/plugin.json` | `mcp_config.json` | `hooks.json`                          |
| **Claude Code** | `.claude-plugin/plugin.json`      | `mcp.json`        | `hooks/claude.json`                   |
| **Codex**       | `plugin.json`                     | `mcp.json`        | `hooks/codex.json`                    |
| **Copilot**     | `plugin.json`                     | `mcp.json`        | `com.github.copilot/hooks/hooks.json` |
| **Devin**       | `.devin-plugin/plugin.json`       | `mcp.json`        | `hooks/devin.json`                    |
