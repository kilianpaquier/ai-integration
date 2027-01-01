# context7

Up-to-date code documentation for LLMs and AI code editors.

<!-- BEGIN_AII_DOCS -->

## MCP server

This plugin registers the [Context7](https://github.com/upstash/context7) server with direct binary call `context7-mcp`.

It resolves library names to Context7-compatible IDs and fetches current, version-specific documentation
for libraries, frameworks, SDKs and APIs.

## Hooks

| Event                                      | Output                                                 | Agent Runtimes                                  |
| ------------------------------------------ | ------------------------------------------------------ | ----------------------------------------------- |
| `PreToolUse`, before a web search or fetch | a reminder to try Context7 before the raw web tool     | Claude Code                                     |
| `PostToolUse`, after a web search or fetch | the same reminder, for the next lookup in the session  | Copilot, Devin (fetch only)                     |
| `SessionStart`                             | a reminder that Context7 is available for library docs | Antigravity, Claude Code, Codex, Copilot, Devin |
| `SubagentStart`                            | the same, for every subagent spawned                   | Claude Code, Codex, Copilot                     |

## Skills

| Skill          | Description                                                                                               |
| -------------- | --------------------------------------------------------------------------------------------------------- |
| `context7-mcp` | Synced as-is from upstream. When to use Context7 over training data or a raw web search for library docs. |
| `context7-cli` | Fallback for fetching docs through the `ctx7` CLI when the Context7 MCP is unavailable or blocked.        |

## Installation

> [!warning]
> [**Node.js**](https://nodejs.org) and either (or both) `context7-mcp` (MCP allowed) or `ctx7` (MCP denied) binaries are needed in `PATH` environment variable to work.
>
> On [**Codex**](https://learn.chatgpt.com/docs/hooks) 0.175.0 or later, use the native plugin and approve its hooks with `/hooks` after each install or update.

**Native plugin (recommended)**:
```sh
my-agent plugin install context7@one-for-all
```

**APM package**:
```sh
apm install kilianpaquier/ai-integration/plugins/context7 -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/ai-integration
apm install context7@one-for-all -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/ai-integration
my-agent --plugin-dir ai-integration/plugins/context7 # load the plugin for a given session
apm install "$(pwd)/ai-integration/plugins/context7" -g # install the plugin on a machine based on local changes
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
