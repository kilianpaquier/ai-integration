# code-simplifier

Simplify and refine recently modified code for clarity, consistency, and maintainability
without changing its behavior.

<!-- BEGIN_AII_DOCS -->

## Skills

| Skill             | Upstream                                                                                                            |
| ----------------- | ------------------------------------------------------------------------------------------------------------------- |
| `code-simplifier` | <https://github.com/anthropics/claude-plugins-official/blob/main/plugins/code-simplifier/agents/code-simplifier.md> |

## Agents

| Agent             | Upstream                                                                                                            |
| ----------------- | ------------------------------------------------------------------------------------------------------------------- |
| `code-simplifier` | <https://github.com/anthropics/claude-plugins-official/blob/main/plugins/code-simplifier/agents/code-simplifier.md> |

## Installation

**Native plugin (recommended)**:
```sh
my-agent plugin marketplace add kilianpaquier/ai-integration
my-agent plugin install code-simplifier@one-for-all
```

**APM package**:
```sh
apm install kilianpaquier/ai-integration/plugins/code-simplifier -g
```

**APM plugin**:
```sh
apm marketplace add kilianpaquier/ai-integration
apm install code-simplifier@one-for-all -g
```

**Local clone**:
```sh
git clone https://gitlab.com/kilianpaquier/ai-integration
my-agent --plugin-dir ai-integration/plugins/code-simplifier # load the plugin for a given session
apm install "$(pwd)/ai-integration/plugins/code-simplifier" -g # install the plugin on a machine based on local changes
```

**Skills CLI**:
```sh
npx skills add kilianpaquier/ai-integration/plugins/code-simplifier -g
```

<!-- END_AII_DOCS -->

## Compatibility table

| Agent Runtime   | Manifest                     | Agent configuration                                  |
| --------------- | ---------------------------- | ---------------------------------------------------- |
| **APM**         | `apm.yml`                    | `.apm/agents/code-simplifier.agent.md`               |
| **Antigravity** | `plugin.json`                | `agents/code-simplifier.agent.md`                    |
| **Claude Code** | `.claude-plugin/plugin.json` | `agents/code-simplifier.agent.md`                    |
| **Codex**       | `.claude-plugin/plugin.json` | -                                                    |
| **Copilot**     | `plugin.json`                | `com.github.copilot/agents/code-simplifier.agent.md` |
| **Cursor**      | `plugin.json`                | -                                                    |
| **Devin**       | `.claude-plugin/plugin.json` | `agents/code-simplifier.agent.md`                    |

## Limitations

On **Codex** and **Cursor**, `code-simplifier` isn't available as an agent, so use the `code-simplifier` skill instead.
