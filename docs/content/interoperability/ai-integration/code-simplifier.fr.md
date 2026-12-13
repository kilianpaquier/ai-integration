---
description: Simplifies and refines code for clarity, consistency, and maintainability while preserving all functionality.
title: Code Simplifier
---

- **Upstream**: <https://github.com/anthropics/claude-plugins-official>
- **Plugin**:
  [https://gitlab.com/kilianpaquier/ai-integration](https://gitlab.com/kilianpaquier/ai-integration/-/tree/main/plugins/code-simplifier)
- **Description**: Simplifies and refines code for clarity, consistency, and maintainability while preserving all functionality.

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
